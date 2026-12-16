package modules.heartMedical.view
{
   import controllers.ClickRoleHead;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.heartMedical.model.HeartMedicalProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HeartMediator extends EventMediator
   {
      
      private var viewer:HeartView = new HeartView();
      
      public function HeartMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      override protected function renderComplete() : void
      {
         super.renderComplete();
         if(viewer.checkIsMaxLevel())
         {
            facade.sendNotification("OPEN_MEDICAL_MEDIATOR",0);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_MODULE");
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:HeartMedicalProxy = facade.retrieveProxy("HeartMedicalProxy") as HeartMedicalProxy;
         var _loc3_:Object = param1.data;
         _loc3_.index = ClickRoleHead.index;
         if(_loc3_.isOpen)
         {
            facade.sendNotification("OPEN_MEDICAL_MEDIATOR",viewer.index);
         }
         else
         {
            _loc2_.heartUpgrade(_loc3_);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ITEM","OPEN_HEART_MEDIATOR","UPDATE_ROLE_HEAD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_ITEM":
            case "UPDATE_ROLE_HEAD":
               viewer.updateItem();
               break;
            case "OPEN_HEART_MEDIATOR":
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

