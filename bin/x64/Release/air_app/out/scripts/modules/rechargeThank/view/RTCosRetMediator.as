package modules.rechargeThank.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.rechargeThank.model.RechargeThankProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RTCosRetMediator extends EventMediator
   {
      
      private var viewer:RTCosRetView = new RTCosRetView();
      
      private var proxy:RechargeThankProxy;
      
      public function RTCosRetMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("RechargeThankProxy") as RechargeThankProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_COS_RET","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_COS_RET":
               container.addChild(viewer);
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

