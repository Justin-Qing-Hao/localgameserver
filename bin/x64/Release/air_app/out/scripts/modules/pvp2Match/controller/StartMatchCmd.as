package modules.pvp2Match.controller
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.ywxgame.models.manager.MPPManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class StartMatchCmd extends SimpleCommand
   {
      
      private static var _pvpData:Object;
      
      private static var _onPrepareCreateOnlineCopyData:Object;
      
      public function StartMatchCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:Object = null;
         var _loc3_:String = param1.getType();
         var _loc2_:Object = param1.getBody();
         trace("StartMatchCmd.type",_loc3_);
         trace("StartMatchCmd",JSON.stringify(_loc2_));
         switch(_loc3_)
         {
            case "onPrepareCreateOnlineCopy":
               StartMatchCmd._onPrepareCreateOnlineCopyData = _loc2_;
               _loc4_ = MPPManager.getIns().getFightData(_loc2_.roomId);
               if(!StartMatchCmd._pvpData && _loc4_)
               {
                  StartMatchCmd._pvpData = _loc4_;
               }
               if(StartMatchCmd._pvpData)
               {
                  this.gtoTo();
               }
               break;
            case "onPlayerJoinWaitingRoom":
               StartMatchCmd._pvpData = _loc2_;
               break;
            case "onCreateOnlineCopy":
            case "onLoadingProgress":
         }
      }
      
      private function gtoTo() : void
      {
         facade.sendNotification("CLOSE_MODULE");
         var _loc1_:int = int(StartMatchCmd._onPrepareCreateOnlineCopyData.dungeonId);
         var _loc3_:int = int(StartMatchCmd._onPrepareCreateOnlineCopyData.roomId);
         var _loc2_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(_loc1_);
         facade.sendNotification("CMD_LOAD_TEAM_BATTLE_ASSET",StartMatchCmd._pvpData);
         StartMatchCmd._onPrepareCreateOnlineCopyData = StartMatchCmd._pvpData = null;
      }
   }
}

