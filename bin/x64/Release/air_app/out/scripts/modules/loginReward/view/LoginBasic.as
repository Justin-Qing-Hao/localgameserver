package modules.loginReward.view
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.proxys.RequestProxy;
   import modules.basic.BasicView;
   import modules.loginReward.iface.ILogin;
   import modules.utils.prop.PropBody;
   
   public class LoginBasic extends BasicView implements ILogin
   {
      
      protected var onePageNum:int;
      
      protected var datas:Array;
      
      protected var btnClose:SimpleButton;
      
      protected var btnGetReward:SimpleButton;
      
      protected var propBody:PropBody;
      
      protected var light:MovieClip;
      
      public var closeHandler:Function;
      
      public var getRewardHandler:Function;
      
      public var goShopHandler:Function;
      
      public var goRechargeHandler:Function;
      
      public var routeHandler:Function;
      
      public function LoginBasic()
      {
         this.moduleName = "loginReward";
         super();
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget == btnClose)
         {
            callClose();
         }
      }
      
      public function callClose() : void
      {
         if(Boolean(closeHandler))
         {
            closeHandler();
         }
      }
      
      public function callGetReward() : void
      {
         if(Boolean(getRewardHandler))
         {
            getRewardHandler();
         }
      }
      
      public function callGoShop() : void
      {
         if(Boolean(goShopHandler))
         {
            goShopHandler();
         }
      }
      
      public function callGoRecharge() : void
      {
         if(Boolean(goRechargeHandler))
         {
            goRechargeHandler();
         }
      }
      
      public function buyItem(param1:int) : void
      {
         var _loc2_:RequestProxy = new RequestProxy();
         _loc2_.buyShop({
            "shopId":param1,
            "count":1
         });
      }
      
      public function update() : void
      {
      }
      
      override public function dispose() : void
      {
         if(propMessage)
         {
            removePropBodyAll(propMessage);
            propMessage = null;
         }
         super.dispose();
      }
   }
}

