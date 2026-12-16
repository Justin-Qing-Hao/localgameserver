package modules.createTeam.view
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.Sprite;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import modules.EventMediator;
   import modules.createTeam.model.CreateTeamProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TeamDoorMediator extends EventMediator
   {
      
      private var viewer:TeamDoorView = new TeamDoorView();
      
      public function TeamDoorMediator(param1:String = null, param2:Object = null, param3:String = null)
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
         var _loc2_:Object = {
            "dungeonId":_loc4_.id,
            "leagueId":UnionManager.getIns().myUnionId
         };
         switch(_loc5_)
         {
            case "SHOW_ALL":
               _loc3_.enterHall(_loc2_);
               break;
            case "BTN_BUY":
               _loc2_.money = _loc4_.money;
               _loc3_.buy(_loc2_);
               break;
            case "BTN_ADD":
               if(viewer.isAutoAdd)
               {
                  _loc3_.autoAdd(_loc2_);
               }
               else
               {
                  _loc3_.enterHall(_loc2_);
               }
               break;
            case "BTN_CREATE":
               _loc3_.createRoom(_loc2_);
               break;
            case "BTN_FIGHT":
               CommandModelManager.goToBattle(_loc4_.id,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,null);
               facade.sendNotification("CLOSE_MODULE");
               break;
            case "BTN_SWEEP":
               _loc3_.openSweep(param1.data);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_TEAM_DOOR","UPDATE_DIFFICULTY","UPDATE_ITEM","UPDATE_SWEEP"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_TEAM_DOOR":
               container.addChild(viewer);
               break;
            case "UPDATE_DIFFICULTY":
               viewer.updateDifficulty(param1.getBody());
               break;
            case "UPDATE_ITEM":
            case "UPDATE_SWEEP":
               if(viewer.parent)
               {
                  viewer.updateItemById();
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

