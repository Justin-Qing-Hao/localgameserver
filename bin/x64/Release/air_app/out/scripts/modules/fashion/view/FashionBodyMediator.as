package modules.fashion.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FashionBodyMediator extends EventMediator
   {
      
      private var viewer:FashionBodyView = new FashionBodyView();
      
      private var bagType:int;
      
      public function FashionBodyMediator(param1:String = null, param2:Object = null, param3:String = null)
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
         facade.sendNotification("ITEM_DRAG",param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_FASION","CLOSE_VIEW","CLOSE_LIGHT","UPDATE_ROLE_HEAD","OPEN_MODULE_PARAM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_FASION":
               if(viewer.parent)
               {
                  viewer.update(param1.getBody());
               }
               break;
            case "CLOSE_VIEW":
            case "CLOSE_LIGHT":
               viewer.clearData();
               break;
            case "UPDATE_ROLE_HEAD":
               viewer.updateRole();
               break;
            case "OPEN_MODULE_PARAM":
               viewer.openModuleParam(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

