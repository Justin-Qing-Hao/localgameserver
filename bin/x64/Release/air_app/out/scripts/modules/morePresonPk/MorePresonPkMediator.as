package modules.morePresonPk
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.ywxgame.models.manager.MPPManager;
   import modules.BasicMediator;
   import modules.morePresonPk.controller.MPPasswordCmd;
   import modules.morePresonPk.model.MPPProxy;
   import modules.morePresonPk.view.MPPRoomMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MorePresonPkMediator extends BasicMediator
   {
      
      private var viewer:MorePresonPkModule;
      
      private var proxy:MPPProxy;
      
      private var _pvpData:Object;
      
      public function MorePresonPkMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as MorePresonPkModule;
         viewer.newAddEventListener("event-click",onSendMessage);
         Unify.showTestVersion(viewer);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(param1.data.lock == 1)
         {
            _loc2_["type"] = 2;
            facade.sendNotification("CMD_PASSWORD_VIEW",_loc2_);
         }
         else
         {
            proxy.joinRoom(_loc2_);
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new MPPProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new MPPRoomMediator("MMP_ROOM_MEDIATOR",viewComponent,moduleName));
         facade.registerCommand("CMD_PASSWORD_VIEW",MPPasswordCmd);
         var _loc1_:int = 6;
         if(proxy.getTimerCountDown("getFriendRequest",_loc1_).time == _loc1_)
         {
            proxy.getRoomList({});
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btnAutoJoin")
         {
            proxy.autoAdd({});
         }
         else if(param1 == "btnCreateRoom")
         {
            proxy.createRoom({});
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_LIST");
         nameList.push("onCreateOnlineCopy","onPrepareCreateOnlineCopy");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc4_:String = null;
         var _loc3_:LevelConfigVO = null;
         var _loc5_:Object = null;
         switch(param1.getName())
         {
            case "CLOSE_MODULE":
               removeMySelf();
               break;
            case "UPDATE_LIST":
               viewer.update();
               break;
            case "onCreateOnlineCopy":
               this.close();
               break;
            case "onPrepareCreateOnlineCopy":
               _loc2_ = int(param1.getBody().dungeonId);
               _loc4_ = param1.getBody().roomId;
               _loc3_ = LevelModelManager.getIns().getLevelByID(_loc2_);
               _loc5_ = MPPManager.getIns().getFightData(_loc4_);
               if(_loc5_)
               {
                  if(_loc3_.isQc2())
                  {
                     _loc5_.data.dungeonId = _loc2_;
                     facade.sendNotification("CMD_LOAD_TEAM_BATTLE_ASSET",_loc5_);
                  }
               }
               else
               {
                  viewer.alert(0,"数据异常");
               }
         }
      }
      
      private function close() : void
      {
         MPPManager.getIns().clear();
         facade.sendNotification("CLOSE_MODULE");
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("MPPProxy");
         facade.removeMediator("MMP_ROOM_MEDIATOR");
         facade.removeCommand("CMD_PASSWORD_VIEW");
      }
   }
}

