package modules.teamThree
{
   import localfix.StageDetails;
   import models.managers.UserModelManager;
   import modules.BasicMediator;
   import modules.teamThree.controller.TTPasswordCmd;
   import modules.teamThree.model.TeamThreeProxy;
   import modules.teamThree.view.RoomSetMediator;
   import modules.teamThree.view.TTRewardMediator;
   import modules.teamThree.view.TeamHallMediator;
   import modules.teamThree.view.TeamRoomMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TeamThreeMediator extends BasicMediator
   {
      
      private var viewer:TeamThreeModule;
      
      private var proxy:TeamThreeProxy;
      
      private var isOutOpen:Boolean;
      
      public function TeamThreeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as TeamThreeModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:int = int(param1.data);
         if(_loc2_ > 0)
         {
            try
            {
               StageDetails.show(viewer,_loc2_ + 10000,UserModelManager.getIns().getCurretPlayerInfo().pMode);
               facade.sendNotification("CMD_CLOSE_MODULE",null,"teamThree");
               return;
            }
            catch(e:Error)
            {
               return;
            }
         }
         facade.sendNotification("OPEN_TEAM_HALL",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new TeamThreeProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new TeamHallMediator("TEAM_HALL",viewComponent,moduleName));
         facade.registerMediator(new TeamRoomMediator("TEAM_ROOM",viewComponent,moduleName));
         facade.registerMediator(new RoomSetMediator("TEAM_ROOM_SET",viewComponent,moduleName));
         facade.registerMediator(new TTRewardMediator("OPEN_DT_REWARD",viewComponent,moduleName));
         facade.registerCommand("CMD_PASSWORD_VIEW",TTPasswordCmd);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btn_qh")
         {
            facade.sendNotification("CMD_CREATE_MODULE",null,"refine");
         }
         else if(param1 == "btn_add")
         {
            proxy.buy(viewer.param);
         }
         else if(param1 == "btnReward")
         {
            facade.sendNotification("OPEN_DT_REWARD");
         }
         else if(param1 == "btnNext")
         {
            viewer.gotoAndStop(2);
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_TAP");
         nameList.push("OPEN_TEAM_ROOM");
         nameList.push("CLOSE_VIEW");
         nameList.push("UPDATE_ITEM");
         nameList.push("UPDATE_REWARD");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_TAP":
               break;
            case "CLOSE_VIEW":
               if(this.isOutOpen)
               {
                  removeMySelf();
               }
               break;
            case "OPEN_TEAM_ROOM":
               viewer.visible = true;
               break;
            case "UPDATE_ITEM":
               if(viewer.parent)
               {
                  viewer.update();
               }
               break;
            case "UPDATE_REWARD":
               viewer.updateTxtRewardNum();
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
         facade.removeProxy("TeamThreeProxy");
         facade.removeMediator("TEAM_HALL");
         facade.removeMediator("TEAM_ROOM");
         facade.removeMediator("TEAM_ROOM_SET");
         facade.removeMediator("OPEN_DT_REWARD");
         facade.removeCommand("CMD_PASSWORD_VIEW");
      }
   }
}

