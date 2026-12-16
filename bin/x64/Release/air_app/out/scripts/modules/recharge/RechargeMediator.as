package modules.recharge
{
   import models.managers.PlatformManager;
   import modules.BasicMediator;
   import modules.recharge.model.RechargeProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RechargeMediator extends BasicMediator
   {
      
      private var viewer:RechargeModule;
      
      private var proxy:RechargeProxy;
      
      public function RechargeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         proxy = new RechargeProxy();
         facade.registerProxy(proxy);
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         viewer = viewComponent as RechargeModule;
         viewer.loginBasic.closeHandler = closeHandler;
         viewer.loginBasic.getRewardHandler = getRewardHandler;
         viewer.loginBasic.goRechargeHandler = goRechargeHandler;
         viewer.loginBasic.goShopHandler = goShopHandler;
      }
      
      protected function closeHandler() : void
      {
         this.removeMySelf();
      }
      
      protected function getRewardHandler(param1:*) : void
      {
         proxy.getReward(param1);
      }
      
      protected function goRechargeHandler() : void
      {
         PlatformManager.getIns().goTopUp();
      }
      
      protected function goShopHandler(param1:Object) : void
      {
         facade.sendNotification("CMD_CREATE_MODULE",{"type":param1},"shop");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_RECHARGE","UPDATE_ITEM","UPDATE_MONEY","CLOSE_MODULE","UPDATE_REWARD_DATA"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_REWARD_DATA":
               viewer.loginBasic.updateData(param1.getBody());
               break;
            case "UPDATE_RECHARGE":
               viewer.loginBasic.update();
               break;
            case "UPDATE_ITEM":
            case "UPDATE_MONEY":
               viewer.loginBasic.update();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("RechargeProxy");
      }
   }
}

