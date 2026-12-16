package modules.garden.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.garden.model.GardenProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GardenProtectSetMediator extends EventMediator
   {
      
      private var viewer:GardenProtectSetView = new GardenProtectSetView();
      
      private var proxy:GardenProxy;
      
      public function GardenProtectSetMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("GardenProxy") as GardenProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         proxy.hisGardenInfo(param1.data);
         viewer.removeFromParent();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(param1 == "btn_open")
         {
            if(GardenProxy.gardenSeverVo.remainEnergyTime > 0)
            {
               viewer.alert(472,"当前拥有能量罩需再开启");
            }
            else
            {
               proxy.setProtect({});
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["GARDEN_PROTECT_OPEN","UPDATE_GARDENINFO"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "GARDEN_PROTECT_OPEN":
               container.addChild(viewer);
               viewer.update();
               break;
            case "UPDATE_GARDENINFO":
               viewer.removeFromParent();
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

