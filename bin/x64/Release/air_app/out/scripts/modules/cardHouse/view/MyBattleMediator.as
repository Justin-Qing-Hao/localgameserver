package modules.cardHouse.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.cardHouse.model.CardHouseProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MyBattleMediator extends EventMediator
   {
      
      private var viewer:MyBattleView = new MyBattleView();
      
      private var proxy:CardHouseProxy;
      
      public function MyBattleMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("CardHouseProxy") as CardHouseProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         switch(param1.dataType)
         {
            case "TYPE_BUY_BOOTH":
               proxy.buyBattle(param1.data);
               break;
            case "TYPE_CREATE":
               proxy.createBattle(param1.data);
               break;
            case "TYPE_REVAMP":
               proxy.createBattle(param1.data);
               break;
            case "TYPE_RELEASE":
               proxy.releaseBattle(param1.data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MY_BATTLE","CLOSE_VIEW","UPDATE_BATTLE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_MY_BATTLE":
               container.addChild(viewer);
               break;
            case "UPDATE_BATTLE":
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

