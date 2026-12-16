package modules.signinReward.view
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.signinReward.iface.ISignin;
   import modules.utils.prop.PropBody;
   
   public class SigninBasic extends BasicView implements ISignin
   {
      
      protected var onePageNum:int;
      
      protected var datas:Array;
      
      protected var btnClose:SimpleButton;
      
      protected var btnGetReward:SimpleButton;
      
      protected var btnShop:SimpleButton;
      
      protected var propBody:PropBody;
      
      protected var light:MovieClip;
      
      public var closeHandler:Function;
      
      public var getRewardHandler:Function;
      
      public var signInHandler:Function;
      
      public var goShopHandler:Function;
      
      public var goRechargeHandler:Function;
      
      public var routeHandler:Function;
      
      public function SigninBasic()
      {
         this.moduleName = "signinReward";
         setConfigData();
         super();
      }
      
      protected function setConfigData() : void
      {
         datas = ItemVoManager.getIns().getSignInVos();
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget == btnClose)
         {
            callClose();
         }
         else if(param1.currentTarget == btnShop)
         {
            callGoShop();
         }
      }
      
      public function callClose() : void
      {
         if(Boolean(closeHandler))
         {
            closeHandler();
         }
      }
      
      public function callGetReward(param1:Object) : void
      {
         if(Boolean(getRewardHandler))
         {
            getRewardHandler(param1);
         }
      }
      
      public function callSignIn(param1:Object) : void
      {
         if(Boolean(signInHandler))
         {
            signInHandler(param1);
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

