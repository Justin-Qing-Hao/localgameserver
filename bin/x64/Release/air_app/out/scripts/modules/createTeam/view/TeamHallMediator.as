package modules.createTeam.view
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.createTeam.model.CreateTeamProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TeamHallMediator extends EventMediator
   {
      
      private var viewer:TeamHallView = new TeamHallView();
      
      public function TeamHallMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc4_:Object = param1.data;
         var _loc5_:String = _loc4_.type;
         var _loc3_:CreateTeamProxy = facade.retrieveProxy("CreateTeamProxy") as CreateTeamProxy;
         var _loc2_:Object = {"roomId":_loc4_.roomId};
         var _loc6_:String = _loc5_;
         if("BTN_ADD" === _loc6_)
         {
            _loc3_.enterRoom(_loc2_);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc3_:CreateTeamProxy = facade.retrieveProxy("CreateTeamProxy") as CreateTeamProxy;
         var _loc2_:Object = {
            "dungeonId":viewer.dungeonId,
            "leagueId":UnionManager.getIns().myUnionId
         };
         switch(param1)
         {
            case "btn_close":
               viewer.removeFromParent();
               facade.sendNotification("OPEN_TEAM_DOOR");
               _loc3_.updateTap(0);
               break;
            case "btn_allList":
               facade.sendNotification("OPEN_TEAM_ALL_BATTLE");
               break;
            case "btn_autoAdd":
               _loc3_.autoAdd(_loc2_);
               break;
            case "btn_createRoom":
               _loc3_.createRoom(_loc2_);
               break;
            case "btn_refresh":
               _loc3_.refreshHall(_loc2_);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_TEAM_HALL"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_TEAM_HALL":
               container.addChild(viewer);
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

