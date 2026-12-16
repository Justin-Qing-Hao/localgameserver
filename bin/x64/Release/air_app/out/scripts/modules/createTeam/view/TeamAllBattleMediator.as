package modules.createTeam.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.createTeam.model.CreateTeamProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TeamAllBattleMediator extends EventMediator
   {
      
      private var viewer:TeamAllBattleView = new TeamAllBattleView();
      
      public function TeamAllBattleMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:CreateTeamProxy = facade.retrieveProxy("CreateTeamProxy") as CreateTeamProxy;
         var _loc2_:Object = {"dungeonId":param1.data};
         _loc3_.enterHall(_loc2_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TEAM_ALL_BATTLE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_TEAM_ALL_BATTLE" === _loc2_)
         {
            container.addChild(viewer);
            viewer.updateItem();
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

