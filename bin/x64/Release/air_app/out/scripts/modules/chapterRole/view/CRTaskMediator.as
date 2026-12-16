package modules.chapterRole.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.chapterRole.model.CRoleProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CRTaskMediator extends EventMediator
   {
      
      private var viewer:CRTaskView = new CRTaskView();
      
      private var proxy:CRoleProxy;
      
      public function CRTaskMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("CRoleProxy") as CRoleProxy;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(_loc2_.hasOwnProperty("id"))
         {
            proxy.commit({"qId":_loc2_.id});
         }
         else
         {
            proxy.openModule(_loc2_.open,_loc2_.param,true);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_CRTASK","CLOSE_VIEW","UPDATE_TASK"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_CRTASK":
               container.addChild(viewer);
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_TASK":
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

