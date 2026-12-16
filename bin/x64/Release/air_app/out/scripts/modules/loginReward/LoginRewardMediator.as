package modules.loginReward
{
   import modules.BasicMediator;
   import modules.loginReward.model.LoginRewardProxy;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class LoginRewardMediator extends BasicMediator
   {
      
      private var viewer:LoginRewardModule;
      
      private var proxy:LoginRewardProxy;
      
      public function LoginRewardMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         proxy = new LoginRewardProxy();
         facade.registerProxy(proxy);
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         viewer = viewComponent as LoginRewardModule;
         viewer.loginBasic.closeHandler = closeHandler;
         viewer.loginBasic.getRewardHandler = getRewardHandler;
         viewer.loginBasic.goShopHandler = goShopHandler;
         viewer.loginBasic.goRechargeHandler = goRechargeHandler;
         viewer.loginBasic.routeHandler = routeHandler;
      }
      
      protected function closeHandler() : void
      {
         this.removeMySelf();
      }
      
      protected function getRewardHandler(param1:String = null) : void
      {
         if(param1 == null)
         {
            proxy.getReward({});
         }
         else if(param1 == "other")
         {
            proxy.getRewardOther({});
         }
         else if(param1 == "otherTicket")
         {
            proxy.getRewardOtherTicket({});
         }
         else if(param1 == "otherUser")
         {
            proxy.getRewardOtherUser({});
         }
         else if(param1 == "otherUserTicket")
         {
            proxy.getRewardOtherUserTicket({});
         }
         else if(param1 == "montherDay")
         {
            proxy.getRewardOther({});
         }
      }
      
      protected function routeHandler(param1:Object) : void
      {
         var _loc2_:String = param1.route;
         switch(_loc2_)
         {
            case "getExtraActivityReward":
               proxy.getRewardOtherUserItem(param1);
               break;
            case "getChildMoney":
               proxy.getChildMoneyReward(param1);
               break;
            case "getRewardGem":
               proxy.getRewardGem(param1);
               break;
            case "buyShop":
               proxy.buyShop(param1);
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
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ITEM","UPDATE_MONEY","UPDATE_RECHARGE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_ITEM":
            case "UPDATE_MONEY":
            case "UPDATE_RECHARGE":
               break;
            default:
               return;
         }
         viewer.loginBasic.update();
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("LoginRewardProxy");
      }
   }
}

