package modules.rechargeThank3.view
{
   import flash.display.Sprite;
   import models.managers.PlatformManager;
   import modules.EventMediator;
   import modules.rechargeThank.model.RechargeThankProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RTRechargeMediator extends EventMediator
   {
      
      private var viewer:RTRechargeView = new RTRechargeView();
      
      private var proxy:RechargeThankProxy;
      
      public function RTRechargeMediator(param1:String = null, param2:Object = null, param3:String = null)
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
         return ["OPEN_RECHARGE","CLOSE_VIEW","CMD_GIVE_ITEM","UPDATE_RECHARGE","UPDATE_ITEM","UPDATE_MONEY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_RECHARGE":
               container.addChild(viewer);
               viewer.update();
               break;
            case "UPDATE_ITEM":
            case "UPDATE_MONEY":
            case "UPDATE_RECHARGE":
               if(viewer.parent)
               {
                  viewer.update();
               }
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

