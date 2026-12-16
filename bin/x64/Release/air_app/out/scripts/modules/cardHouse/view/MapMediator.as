package modules.cardHouse.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.cardHouse.model.CardHouseProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MapMediator extends EventMediator
   {
      
      private var viewer:MapView = new MapView();
      
      private var proxy:CardHouseProxy;
      
      public function MapMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("CardHouseProxy") as CardHouseProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.dataType;
         if("TYPE_BUY_MAP" === _loc2_)
         {
            proxy.buyMap(param1.data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MAP","UPDATE_MAP","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_MAP":
               container.addChild(viewer);
               viewer.updateMoney();
               break;
            case "UPDATE_MAP":
               viewer.refreshData();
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

