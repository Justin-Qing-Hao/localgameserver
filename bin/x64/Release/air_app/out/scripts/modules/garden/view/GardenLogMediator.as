package modules.garden.view
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.garden.model.GardenProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GardenLogMediator extends EventMediator
   {
      
      private var viewer:GardenLogView = new GardenLogView();
      
      private var proxy:GardenProxy;
      
      public function GardenLogMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("GardenProxy") as GardenProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         if(UnionManager.getIns().myJob == 5)
         {
            viewer.alert(1090);
            return;
         }
         proxy.hisGardenInfo(param1.data);
         viewer.removeFromParent();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["GARDEN_LOG_OPEN","garden.gardenLog.getLog"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "GARDEN_LOG_OPEN":
               container.addChild(viewer);
               proxy.log({});
               break;
            case "garden.gardenLog.getLog":
               viewer.setData(param1.getBody());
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

