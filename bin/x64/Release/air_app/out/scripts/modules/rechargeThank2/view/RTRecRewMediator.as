package modules.rechargeThank2.view
{
   import flash.display.Sprite;
   import models.managers.PlatformManager;
   import modules.EventMediator;
   import modules.rechargeThank2.model.RechargeThankProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RTRecRewMediator extends EventMediator
   {
      
      private var viewer:RTRecRewView = new RTRecRewView();
      
      private var proxy:RechargeThankProxy;
      
      public function RTRecRewMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("RechargeThankProxy") as RechargeThankProxy;
         viewer.getRewardHandler = getRewardHandler;
         viewer.goRechargeHandler = goRechargeHandler;
      }
      
      protected function getRewardHandler(param1:*) : void
      {
         proxy.getReward(param1);
      }
      
      protected function goRechargeHandler() : void
      {
         PlatformManager.getIns().goTopUp();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_REC_REW","CLOSE_VIEW","UPDATE_RECHARGE","UPDATE_ITEM","UPDATE_MONEY","UPDATE_BAOQUAN"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_REC_REW":
               container.addChild(viewer);
               break;
            case "UPDATE_RECHARGE":
            case "UPDATE_ITEM":
            case "UPDATE_MONEY":
               viewer.update();
               break;
            case "UPDATE_BAOQUAN":
               viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

