package modules.heartMedical.view
{
   import controllers.ClickRoleHead;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.heartMedical.model.HeartMedicalProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MedicalMediator extends EventMediator
   {
      
      private var viewer:MedicalView = new MedicalView();
      
      public function MedicalMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:HeartMedicalProxy = facade.retrieveProxy("HeartMedicalProxy") as HeartMedicalProxy;
         var _loc3_:Object = param1.data;
         _loc3_.index = ClickRoleHead.index;
         _loc2_.useMedical(_loc3_);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_MODULE");
         }
         else if(param1 == "btn_ldl")
         {
            facade.sendNotification("CLOSE_MODULE");
            facade.sendNotification("CMD_CREATE_MODULE",null,"stove");
         }
         else if(param1 == "btn_cjxh")
         {
            facade.sendNotification("OPEN_HEART_MEDIATOR");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ITEM","OPEN_MEDICAL_MEDIATOR","UPDATE_ROLE_HEAD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_ITEM":
            case "UPDATE_ROLE_HEAD":
               viewer.updateItem();
               break;
            case "OPEN_MEDICAL_MEDIATOR":
               container.addChild(viewer);
               viewer.setTabbar(int(param1.getBody()));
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

