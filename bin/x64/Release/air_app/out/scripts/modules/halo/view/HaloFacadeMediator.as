package modules.halo.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.halo.model.HaloProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HaloFacadeMediator extends EventMediator
   {
      
      private var viewer:HaloFacadeView = new HaloFacadeView();
      
      private var proxy:HaloProxy;
      
      public function HaloFacadeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("HaloProxy") as HaloProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(param1.data.type == 0)
         {
            proxy.activeFacade(param1.data);
         }
         else
         {
            proxy.useFacade(param1.data);
         }
      }
      
      protected function onChange(param1:MoonEvent) : void
      {
         if(param1.data.name == "btn_up_down")
         {
            proxy.upDown(param1.data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_FACADE","CLOSE_VIEW","UPDATE_HALO","UPDATE_ATTR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_FACADE":
               container.addChild(viewer);
               break;
            case "UPDATE_HALO":
               viewer.updateData(param1.getBody());
               break;
            case "UPDATE_ATTR":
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

