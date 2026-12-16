package modules.signinReward
{
   import modules.BasicMediator;
   import modules.signinReward.model.SigninRewardProxy;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SigninRewardMediator extends BasicMediator
   {
      
      private var viewer:SigninRewardModule;
      
      private var proxy:SigninRewardProxy;
      
      public function SigninRewardMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         proxy = new SigninRewardProxy();
         facade.registerProxy(proxy);
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         viewer = viewComponent as SigninRewardModule;
         viewer.loginBasic.closeHandler = closeHandler;
         viewer.loginBasic.getRewardHandler = getRewardHandler;
         viewer.loginBasic.signInHandler = signInHandler;
         viewer.loginBasic.goShopHandler = goShopHandler;
         viewer.loginBasic.goRechargeHandler = goRechargeHandler;
         viewer.loginBasic.routeHandler = routeHandler;
      }
      
      protected function closeHandler() : void
      {
         this.removeMySelf();
      }
      
      protected function getRewardHandler(param1:Object) : void
      {
         proxy.getReward(param1);
      }
      
      protected function signInHandler(param1:Object) : void
      {
         if(param1.label == "tiqianqian")
         {
            proxy.signInAhead(param1);
         }
         else if(param1.hasOwnProperty("day"))
         {
            proxy.signInAgain(param1);
         }
         else
         {
            proxy.signIn(param1);
         }
      }
      
      protected function goShopHandler(param1:int) : void
      {
         facade.sendNotification("CMD_CREATE_MODULE",{"type":param1},"shop");
      }
      
      protected function goRechargeHandler() : void
      {
         Unify.goTopUp();
      }
      
      protected function routeHandler(param1:Object) : void
      {
         var _loc2_:String = param1.route;
         var _loc3_:String = _loc2_;
         if("路由名" !== _loc3_)
         {
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("UPDATE_ITEM" === _loc2_)
         {
            viewer.loginBasic.update();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("SigninRewardProxy");
      }
   }
}

