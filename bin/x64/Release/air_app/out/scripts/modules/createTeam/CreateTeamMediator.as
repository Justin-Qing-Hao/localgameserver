package modules.createTeam
{
   import modules.BasicMediator;
   import modules.createTeam.model.CreateTeamProxy;
   import modules.createTeam.view.TeamAllBattleMediator;
   import modules.createTeam.view.TeamDoorMediator;
   import modules.createTeam.view.TeamHallMediator;
   import modules.createTeam.view.TeamRoomMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateTeamMediator extends BasicMediator
   {
      
      private var viewer:CreateTeamModule;
      
      private var proxy:CreateTeamProxy;
      
      private var isOutOpen:Boolean;
      
      public function CreateTeamMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as CreateTeamModule;
         viewer.newAddEventListener("DIFFICULTY",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         CreateTeamProxy(proxy).difficultyChange(int(param1.data));
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new CreateTeamProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new TeamDoorMediator("TEAM_DOOR",viewComponent,moduleName));
         facade.registerMediator(new TeamHallMediator("TEAM_HALL",viewComponent,moduleName));
         facade.registerMediator(new TeamRoomMediator("TEAM_ROOM",viewComponent,moduleName));
         facade.registerMediator(new TeamAllBattleMediator("TEAM_ALL_BATTLE",viewComponent,moduleName));
         facade.sendNotification("OPEN_TEAM_DOOR");
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_TAP");
         nameList.push("OPEN_TEAM_ROOM");
         nameList.push("CLOSE_VIEW");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_TAP":
               viewer.setData(param1.getBody());
               break;
            case "CLOSE_VIEW":
               if(this.isOutOpen)
               {
                  removeMySelf();
               }
               break;
            case "OPEN_TEAM_ROOM":
               viewer.visible = true;
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         this.isOutOpen = false;
         var _loc2_:Object = param1.localData;
         if(_loc2_ && _loc2_.hasOwnProperty("dungeonId"))
         {
            this.isOutOpen = true;
            viewer.visible = false;
            if(_loc2_.hasOwnProperty("roomId"))
            {
               proxy.enterRoom(_loc2_);
            }
            else
            {
               proxy.createRoom(_loc2_);
            }
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("CreateTeamProxy");
         facade.removeMediator("TEAM_DOOR");
         facade.removeMediator("TEAM_HALL");
         facade.removeMediator("TEAM_ROOM");
      }
   }
}

