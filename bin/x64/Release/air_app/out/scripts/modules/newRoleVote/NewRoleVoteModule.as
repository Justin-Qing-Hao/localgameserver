package modules.newRoleVote
{
   import flash.text.TextField;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   
   public class NewRoleVoteModule extends BasicModule
   {
      
      protected var items:Array = [];
      
      protected var maxView:MaxView;
      
      public function NewRoleVoteModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc3_:int = 0;
         var _loc1_:MinView = null;
         mainPanel = addMovieClip("mainPanel");
         super.render();
         maxView = new MaxView(this.moduleName);
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc1_ = new MinView(this.moduleName);
            _loc1_.setIndex(_loc3_);
            _loc1_.newAddEventListener("start",openMax);
            _loc1_.newAddEventListener("event-click",onVote);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc3_++;
         }
         Unify.displayRank(items,2,123,9,275,124);
         this.createTextField(205,534,435,21,"center",14).text = Unify.tip(1217);
         var _loc2_:TextField = TextManager.createTextMultiline(258,69,435,50,16);
         this.addChild(_loc2_);
         _loc2_.text = Unify.tip(1218);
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
      
      protected function openMax(param1:MoonEvent) : void
      {
         this.addChild(maxView);
         maxView.setIndex(int(param1.data));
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
import models.configs.CommonConfig;
import modules.basic.BasicView;
import modules.utils.IconLoad;

class MinView extends BasicView
{
   
   protected var index:int = 0;
   
   protected var txtNum:TextField;
   
   protected var icon:MovieClip;
   
   protected var btnGet:SimpleButton;
   
   protected var iconLoad:IconLoad;
   
   public function MinView(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("minItem");
      txtNum = this.createTextField(28,163,89,25,"center",18,16776960,true,5382913);
      icon = this.getMc("icon");
      icon.buttonMode = true;
      icon.addEventListener("click",onOpenMax);
      btnGet = this.getBtn("btnGet");
      btnGet.addEventListener("click",onClickVote);
      iconLoad = new IconLoad();
      this.getMc("icon").addChild(iconLoad);
   }
   
   public function setIndex(param1:int) : void
   {
      index = param1;
      var _loc2_:String = CommonConfig.voleOption.split(";")[param1];
      iconLoad.load(iconLoad.getIconUrlByType("newRoleVote",_loc2_));
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:int = 0;
      if(param1.voteNum > 0)
      {
         _loc2_ = int(param1.vote[index] || 0);
         txtNum.text = "票数：" + _loc2_;
         btnGet.visible = false;
      }
   }
   
   protected function onOpenMax(param1:MouseEvent) : void
   {
      this.newDispatchEvent("start",index);
   }
   
   protected function onClickVote(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",index);
   }
   
   override public function dispose() : void
   {
      if(btnGet)
      {
         btnGet.removeEventListener("click",onClickVote);
         icon.removeEventListener("click",onOpenMax);
      }
      super.dispose();
   }
}

class MaxView extends BasicView
{
   
   protected var iconLoad:IconLoad;
   
   public function MaxView(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("maxItem");
      this.addBtnEventByName("btn_close");
      iconLoad = new IconLoad();
      this.getMc("icon").addChild(iconLoad);
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.removeFromParent();
   }
   
   public function setIndex(param1:int) : void
   {
      var _loc2_:String = CommonConfig.voleOption.split(";")[param1];
      iconLoad.load(iconLoad.getIconUrlByType("newRoleVote",_loc2_));
   }
}
