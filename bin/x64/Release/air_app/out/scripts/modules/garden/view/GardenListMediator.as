package modules.garden.view
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.garden.model.GardenProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GardenListMediator extends EventMediator
   {
      
      private var viewer:GardenListView = new GardenListView();
      
      private var proxy:GardenProxy;
      
      public function GardenListMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("GardenProxy") as GardenProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         proxy.hisGardenInfo(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["GARDEN_LIST_OPEN","UPDATE_GARDENINFO","scene.gardenHandler.getGardenSimpleInfo"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "GARDEN_LIST_OPEN":
               container.addChild(viewer);
               if(viewer.hasData == false)
               {
                  proxy.list({"uids":UnionManager.getIns().uids});
               }
               break;
            case "UPDATE_GARDENINFO":
               viewer.removeFromParent();
               break;
            case "scene.gardenHandler.getGardenSimpleInfo":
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

