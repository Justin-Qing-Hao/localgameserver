package modules.cardHouse.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.cardHouse.model.CardHouseProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MyCardMediator extends EventMediator
   {
      
      private var viewer:MyCardlView = new MyCardlView();
      
      private var proxy:CardHouseProxy;
      
      public function MyCardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("CardHouseProxy") as CardHouseProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.upgrade(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MY_CARD","CLOSE_VIEW","UPDATE_CARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_MY_CARD":
               container.addChild(viewer);
               viewer.updateMoney();
               break;
            case "UPDATE_CARD":
               if(viewer.parent)
               {
                  viewer.refreshData();
               }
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

