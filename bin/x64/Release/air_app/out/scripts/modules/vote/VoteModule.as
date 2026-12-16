package modules.vote
{
   import models.managers.DateModelManager;
   import models.vo.module.VoteVo;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class VoteModule extends BasicModule
   {
      
      protected var items:Array = [];
      
      protected var config:VoteVo;
      
      public function VoteModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         super.render();
         initConfig();
         initText();
         createItem();
      }
      
      protected function initConfig() : void
      {
         var _loc3_:int = 0;
         var _loc2_:VoteVo = null;
         var _loc1_:Array = Unify.vos("Vote");
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc3_];
            if(getJudgeCondition(_loc2_.roleId))
            {
               if(DateModelManager.getIns().isTimeWithinByActivityId(_loc2_.activityId))
               {
                  config = _loc2_;
                  break;
               }
            }
            _loc3_++;
         }
         this.newDispatchEvent("start",{"id":config.id});
      }
      
      protected function initText() : void
      {
         this.createTitleText(284,98,348,config.voteTitle,0,"center",16);
         this.createTitleText(284,143,348,config.roleName,0,"center",16);
         this.createTitleText(284,167,348,"需要战力：" + TipsManager.selectColor(String(config.power),"#B64500"),0,"center",16);
         this.createTitleText(284,499,348,"一个账号可投一票  " + Unify.getEndTime(null,config.activityId),0,"center",14,9458224);
      }
      
      protected function createItem() : void
      {
         var _loc5_:int = 0;
         var _loc4_:String = null;
         var _loc3_:String = null;
         var _loc2_:ItemView = null;
         var _loc1_:Array = [config.voteText1,config.voteText2,config.voteText3];
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            _loc4_ = "voteText" + (_loc5_ + 1);
            _loc3_ = config[_loc4_];
            if(_loc3_)
            {
               _loc2_ = new ItemView(this.moduleName);
               _loc2_.name = _loc4_;
               _loc2_.setIndex(_loc5_ + 1,_loc3_);
               _loc2_.newAddEventListener("event-click",onClick);
               this.addChild(_loc2_);
               items.push(_loc2_);
            }
            _loc5_++;
         }
         Unify.displayRank(items,1,0,12,225,206);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         _loc2_.id = config.id;
         this.newDispatchEvent("event-click",_loc2_);
      }
      
      protected function getJudgeCondition(param1:int) : Boolean
      {
         var _loc2_:Array = [Unify.player.p1.charId];
         if(Unify.hasP2)
         {
            _loc2_.push(Unify.player.p2.charId);
         }
         if(_loc2_.indexOf(param1) >= 0)
         {
            return true;
         }
         return false;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            items[_loc2_].setData(param1);
            _loc2_++;
         }
      }
      
      protected function onVote(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
   }
}

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import modules.basic.BasicView;
import modules.utils.IconLoad;

class ItemView extends BasicView
{
   
   protected var index:int = 1;
   
   protected var txtNum:TextField;
   
   protected var txtDesc:TextField;
   
   protected var title:MovieClip;
   
   protected var btn:SimpleButton;
   
   protected var iconLoad:IconLoad;
   
   public function ItemView(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("item");
      txtDesc = this.createtTitleTextMultiline(50,5,305,90,"",0,14,6233605,false,0,2);
      txtNum = this.createTextField(388,33,84,23);
      title = this.getMc("title");
      btn = this.getBtn("btn");
      btn.addEventListener("click",onClickVote);
   }
   
   public function setIndex(param1:int, param2:String) : void
   {
      index = param1;
      title.gotoAndStop(index);
      txtDesc.htmlText = param2;
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:int = 0;
      if(param1.voteNum > 0)
      {
         _loc2_ = int(param1.vote[this.name] || 0);
         txtNum.text = "票数：" + _loc2_;
         btn.visible = false;
      }
   }
   
   protected function onClickVote(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"voteKey":this.name});
   }
   
   override public function dispose() : void
   {
      if(btn)
      {
         btn.removeEventListener("click",onClickVote);
      }
      super.dispose();
   }
}
