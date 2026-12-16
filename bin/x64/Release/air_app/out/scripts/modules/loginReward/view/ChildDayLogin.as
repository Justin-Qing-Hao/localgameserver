package modules.loginReward.view
{
   import com.ywxgame.models.manager.ActivityManager;
   import com.ywxgame.models.manager.LoginRewardOtherUserManager;
   import com.ywxgame.models.manager.RechargeManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.vo.module.ItemVoManager;
   import modules.loginReward.iface.ILogin;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McMoreButton;
   
   public class ChildDayLogin extends LoginBasic implements ILogin
   {
      
      private var mcSignBtn:McButton;
      
      private var mcRewardBtn:McButton;
      
      private var mcRechargeBtn:McMoreButton;
      
      private var currDay:String;
      
      private var icon:MovieClip;
      
      private var txtTip:TextField;
      
      private var txtExp:TextField;
      
      private var shopId:int = 99064;
      
      public function ChildDayLogin()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("sixOne");
         btnClose = mainPanel["btn_close"];
         btnClose.addEventListener("click",onClick);
         mcRewardBtn = this.createMcButton("btnGetReward");
         mcSignBtn = this.createMcButton("btnSign");
         mcRechargeBtn = this.createMcMoreButton("btnRecharge");
         this.createItem();
         update();
      }
      
      protected function createItem() : void
      {
         currDay = DateModelManager.getIns().getYearMonthDate(GameData.serverTime);
         icon = mainPanel["icon"];
         icon.gotoAndStop(1);
         txtTip = this.createTextField(256,556,426,25,"center",18,16776960,true);
         txtTip.text = ItemVoManager.getIns().getTipsContentById(395);
         txtExp = this.createTextField(401,101,126,25,"center",18,16737792);
         this.updateExp();
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         if(e.currentTarget == mcSignBtn)
         {
            getRewardHandler("otherUser");
         }
         else if(e.currentTarget == mcRechargeBtn)
         {
            againSure(1099).backFunction = function():void
            {
               routeHandler({
                  "route":"buyShop",
                  "shopId":shopId,
                  "count":1
               });
            };
         }
         else
         {
            againSure(214).backFunction = (function():*
            {
               var back:Function;
               return back = function():void
               {
                  routeHandler({
                     "route":"getExtraActivityReward",
                     "activeId":CommonConfig.landingRewardOtherUser
                  });
               };
            })();
         }
      }
      
      override public function update() : void
      {
         var _loc1_:Boolean = LoginRewardOtherUserManager.getIns().todayIsGetReward;
         if(_loc1_)
         {
            removeMcBtnEvent(mcSignBtn);
            mcSignBtn.buttonmc.gotoAndStop(4);
         }
         this.updateExp();
         this.checkIsGet();
      }
      
      private function updateExp() : void
      {
         var _loc1_:int = LoginRewardOtherUserManager.getIns().allDay;
         var _loc2_:int = LoginRewardOtherUserManager.getIns().childMoney;
         _loc2_ = _loc2_ >= _loc1_ ? _loc1_ : _loc2_;
         txtExp.text = "点亮进度：" + _loc2_ + "/6";
         icon.gotoAndStop(_loc2_ + 1);
         mcRewardBtn.visible = _loc2_ >= _loc1_;
         if(mcRewardBtn.visible)
         {
            this.noLight();
         }
      }
      
      private function checkIsGet() : void
      {
         var _loc1_:int = Number(CommonConfig.singleRecharge);
         var _loc2_:Object = RechargeManager.getIns().getDataById(_loc1_);
         if(_loc2_)
         {
            if(_loc2_.status != 1)
            {
               if(_loc2_.status == 2)
               {
               }
            }
         }
         if(ActivityManager.getIns().getDataOtherById(CommonConfig.landingRewardOtherUser))
         {
            this.noLight();
            mcRewardBtn.removeEvent();
            mcRewardBtn.visible = true;
            mcRewardBtn.isButtonModel = false;
            mcRewardBtn.buttonmc.gotoAndStop(4);
         }
      }
      
      private function noLight() : void
      {
         mcSignBtn.buttonIsEnabled(false);
         mcRechargeBtn.buttonIsEnabled(false);
      }
      
      override public function dispose() : void
      {
         if(btnClose)
         {
            btnClose.removeEventListener("click",onClick);
            btnClose = null;
         }
         if(mcRewardBtn)
         {
            removeMcBtnEvent(mcRewardBtn);
            mcRewardBtn.dispose();
            mcRewardBtn = null;
         }
         if(mcRechargeBtn)
         {
            removeMcBtnEvent(mcRechargeBtn);
            mcRechargeBtn.dispose();
            mcRechargeBtn = null;
         }
         if(mcSignBtn)
         {
            removeMcBtnEvent(mcSignBtn);
            mcSignBtn.dispose();
            mcSignBtn = null;
         }
         super.dispose();
      }
   }
}

