package modules.garden.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.garden.model.GardenProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GardenBagMediator extends EventMediator
   {
      
      private var viewer:GardenBagView = new GardenBagView();
      
      private var proxy:GardenProxy;
      
      private var soilIndex:int = 0;
      
      public function GardenBagMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("GardenProxy") as GardenProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Object = null;
         if(param1.data.type == 0)
         {
            _loc2_ = param1.data;
            _loc2_["soilIndex"] = soilIndex;
            proxy.sow(_loc2_);
         }
         else
         {
            facade.sendNotification("CMD_CREATE_MODULE",13,"shop");
         }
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
         return ["GARDEN_BAG_OPEN","CMD_CONSUME_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "GARDEN_BAG_OPEN":
               soilIndex = int(param1.getBody());
               container.addChild(viewer);
               viewer.setData();
               break;
            case "CMD_CONSUME_ITEM":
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

