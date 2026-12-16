package modules.chapterRole.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.chapterRole.model.CRoleProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CRFaBaoSelectMediator extends EventMediator
   {
      
      private var viewer:CRFaBaoSelectView = new CRFaBaoSelectView();
      
      private var proxy:CRoleProxy;
      
      public function CRFaBaoSelectMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("CRoleProxy") as CRoleProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         proxy.selectFabao(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_CR_FB_SELECT","OPEN_CR_FB_ATTR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_CR_FB_SELECT":
               container.addChild(viewer);
               break;
            case "OPEN_CR_FB_ATTR":
               viewer.removeFromParent();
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

