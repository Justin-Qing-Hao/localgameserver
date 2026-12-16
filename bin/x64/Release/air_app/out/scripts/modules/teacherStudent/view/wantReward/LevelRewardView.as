package modules.teacherStudent.view.wantReward
{
   import com.ywxgame.models.manager.GiftBagManager;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class LevelRewardView extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      private var array:Array = [];
      
      public function LevelRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClipAt("levelRewardPanel");
         super.render();
         onePageNum = 4;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,4,126,135);
         this.setData();
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      private function setData() : void
      {
         var _loc1_:Boolean = false;
         var _loc3_:Array = Unify.vos("TeacherReward");
         for each(var _loc2_:Object in _loc3_)
         {
            if(_loc2_.type == 1)
            {
               _loc1_ = GiftBagManager.getIns().hasGiftById(_loc2_.id);
               _loc2_.isGet = _loc1_ ? 1 : 0;
               array.push(_loc2_);
            }
         }
         Unify.arraySortByParams(array,["isGet","id"]);
         total = array.length;
         createNumPageBar(total,448,475);
      }
      
      public function update() : void
      {
         if(mainPanel)
         {
            updateViewer(recordPage);
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc4_);
            if(_loc3_ < total)
            {
               _loc2_ = items[_loc4_];
               _loc2_.visible = true;
               _loc2_.setData(array[_loc3_]);
            }
            _loc4_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.GiftBagManager;
import com.ywxgame.models.manager.TSManager;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.RewardVo;
import models.vo.module.TeacherRewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;

class Item extends BasicView
{
   
   private var iconLevel:MovieClip;
   
   private var txtLevel:TextField;
   
   private var txtTip:TextField;
   
   private var vo:TeacherRewardVo;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      super.initialization();
      mainPanel = addMovieClipAt("levelRewardItem");
      txtLevel = this.createTextField(43,28,48,27,"center",20,16777215,true,5189918);
      txtTip = this.createTextField(494,54,180,23);
      propMessage = this.createPropBodyMessage(154,10,4,4,12);
      this.addBtnEventByName("btn");
   }
   
   public function setData(param1:Object) : void
   {
      var _loc6_:int = 0;
      this.vo = param1 as TeacherRewardVo;
      this.txtLevel.text = this.vo.level + "级";
      this.txtTip.text = Unify.tip(722,this.vo.liking);
      var _loc5_:RewardVo = Unify.vo(this.vo.rewardId,"Reward") as RewardVo;
      this.removePropBodyAll(propMessage);
      _loc6_ = 0;
      while(_loc6_ < _loc5_.itemIds.length)
      {
         this.propMessage.propBodys[_loc6_].addPropByItemVo(new ItemVo(_loc5_.itemIds[_loc6_],_loc5_.itemNums[_loc6_]));
         _loc6_++;
      }
      this.addPropBodyEvent(propMessage);
      var _loc3_:Boolean = GiftBagManager.getIns().hasGiftById(param1.id);
      mainPanel.iconGet.visible = _loc3_;
      mainPanel.btn.visible = !_loc3_;
      var _loc4_:Boolean = Unify.playerLevel >= this.vo.level;
      var _loc2_:Boolean = TSManager.getIns().myTeacherLiking >= this.vo.liking;
      _loc3_ = _loc4_ && _loc2_;
      this.buttonIsGray(this.getBtn("btn"),!_loc3_);
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      if(Unify.playerLevel >= vo.level)
      {
         this.newDispatchEvent("event-click",{"giftId":vo.id});
      }
      else
      {
         alert(0,"等级不足");
      }
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn");
      super.dispose();
   }
}
