package modules.fashion.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FashionBagMediator extends EventMediator
   {
      
      private var viewer:FashionBagView = new FashionBagView();
      
      public function FashionBagMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         container.addChild(viewer);
         viewer.newAddEventListener("event-down",onSendMessage);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CMD_ITEM_TRANSPOND",param1.data,"ITEM_FROM_BAG");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_FASION","UPDATE_BAOZHU","REFRESH_BAG"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_FASION":
            case "UPDATE_BAOZHU":
            case "REFRESH_BAG":
               break;
            default:
               return;
         }
         viewer.updateItem();
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

