package modules.rechargeThank3.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import modules.EventMediator;
   import modules.rechargeThank.model.RechargeThankProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RTSuperMediator extends EventMediator
   {
      
      private var viewer:RTSuperView = new RTSuperView();
      
      private var proxy:RechargeThankProxy;
      
      public function RTSuperMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("RechargeThankProxy") as RechargeThankProxy;
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         sendMessage();
      }
      
      protected function sendMessage() : void
      {
         proxy.getRewardSuper();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SUPER","CLOSE_VIEW","UPDATE_ITEM","UPDATE_MONEY","UPDATE_RECHARGE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_SUPER":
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

