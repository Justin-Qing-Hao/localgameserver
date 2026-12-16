package viewers.container
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.frame.MediatorBase;
   import flash.utils.Timer;
   import models.constants.Const;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import models.vo.RequestVO;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import viewers.component.RequestQcTip;
   
   public class TownBattleMapMediator extends MediatorBase
   {
      
      public static var list:Array = [];
      
      private var timer:Timer;
      
      private var _QcData:Object;
      
      public function TownBattleMapMediator(param1:Object)
      {
         super("Battle",param1);
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         if(list.length > 0)
         {
            while(list.length > 0)
            {
               getViewComponent().onPlayerAdd(list.shift());
            }
         }
         if(ModelManager.getIns().isTownCityShowOtherPlayer == false)
         {
            facade.sendNotification("NF_TOWN_CITY_HIDE_OTHER_PLAYERS");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [Const.NF_SERVER_RECONNECT,"NF_ON_RECEIVE_SERVER_FRAME","onEnterMap","onMoveMap","onExitMap","onRequestPK","onRequestPetPK","onRequestPKResult","onRequestPetPKResult","onRideHorse","onPetPK","onPrepareCreateOnlineCopy","onPlayerJoinWaitingRoom","NF_TOWN_CITY_SHOW_OTHER_PLAYERS","NF_TOWN_CITY_HIDE_OTHER_PLAYERS","nfPlayerChangeFashion","REFRESH_DATA","nfReName","UPDATE_SCREEN_MAN","UPDATE_TASK_NAVIGATE","NF_JOIN_BATTLE_PLAYER","NF_CHANGE_WEAPON_SPIRIT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:Object = null;
         var _loc7_:Object = null;
         var _loc6_:String = null;
         var _loc8_:RequestQcTip = null;
         _loc6_ = null;
         _loc8_ = null;
         var _loc2_:int = 0;
         var _loc5_:LevelConfigVO = null;
         var _loc3_:Object = null;
         _loc2_ = 0;
         _loc5_ = null;
         switch(param1.getName())
         {
            case "nfGoToNextScreen":
               break;
            case Const.NF_SERVER_RECONNECT:
               if(param1.getBody() == null)
               {
                  CommandModelManager.pause();
               }
               else
               {
                  CommandModelManager.resume();
               }
               break;
            case "nfPlayerChangeFashion":
               getViewComponent().updateEquipment(param1.getBody());
               break;
            case "REFRESH_DATA":
               getViewComponent().updateEquipmentWardRobe(param1.getBody());
               break;
            case "NF_PLAYER_CHANGE_MAGIC_WEAPON":
               break;
            case "NF_ON_RECEIVE_SERVER_FRAME":
               getViewComponent().onReceiveServerFrame(param1.getBody());
               break;
            case "onRideHorse":
               getViewComponent().onRideHorse(param1.getBody());
               break;
            case "onPetPK":
               _loc7_ = param1.getBody();
               trace("a");
               CommandModelManager.goToBattle(50070,1,false,1,{
                  "data":[_loc7_.data[0].data,_loc7_.data[1].data],
                  "message":{"randomSeed":_loc7_.rnd},
                  "see":true
               });
               break;
            case "onEnterMap":
               getViewComponent().onPlayerAdd(param1.getBody());
               break;
            case "onMoveMap":
               _loc4_ = param1.getBody();
               getViewComponent().onPlayerMove(_loc4_);
               break;
            case "onExitMap":
               _loc4_ = param1.getBody();
               getViewComponent().onPlayerLeave(_loc4_);
               break;
            case "onRequestPK":
               _loc4_ = param1.getBody();
               CommandModelManager.ShowFriendRqeust(_loc4_);
               break;
            case "onRequestPetPK":
               _loc4_ = param1.getBody();
               CommandModelManager.ShowPetRqeust(_loc4_);
               break;
            case "onRequestPKResult":
               _loc4_ = param1.getBody();
               if(_loc4_.isAgree == false)
               {
                  _loc6_ = _loc4_.message;
                  CreateComponent.createAutoWarnBar(_loc6_);
               }
               _loc8_ = this.getViewComponent().getRequestQcTip(_loc4_.name);
               if(_loc8_)
               {
                  _loc8_.dispose();
               }
               break;
            case "onRequestPetPKResult":
               _loc4_ = param1.getBody();
               if(_loc4_.isAgree == false)
               {
                  _loc6_ = _loc4_.message;
                  CreateComponent.createAutoWarnBar(_loc6_);
                  CommandModelManager._inPetQc = false;
               }
               _loc8_ = this.getViewComponent().getRequestQcTip(_loc4_.name);
               if(_loc8_)
               {
                  _loc8_.dispose();
               }
               break;
            case "NF_TOWN_CITY_SHOW_OTHER_PLAYERS":
               getViewComponent().Show();
               break;
            case "NF_TOWN_CITY_HIDE_OTHER_PLAYERS":
               getViewComponent().Hide();
               break;
            case "nfReName":
               getViewComponent().OnPetReName();
               break;
            case "UPDATE_TASK_NAVIGATE":
               getViewComponent().onUpdateTask();
               break;
            case "onPrepareCreateOnlineCopy":
               _loc2_ = int(param1.getBody().dungeonId);
               _loc5_ = LevelModelManager.getIns().getLevelByID(_loc2_);
               if(_loc5_.isQc() || _loc5_.isXzQc())
               {
                  if(facade.hasMediator("TEAM_ROOM") == false)
                  {
                     this.getViewComponent().clearRequestQcTip();
                     if(_QcData)
                     {
                        facade.sendNotification("CMD_LOAD_TEAM_BATTLE_ASSET",_QcData);
                     }
                  }
                  else if(facade.hasMediator("TEAM_ROOM"))
                  {
                     _loc3_ = facade.retrieveMediator("TEAM_ROOM").getViewComponent();
                     if(_loc3_ && _loc3_.parent)
                     {
                        CreateComponent.createAutoWarnBar("高级副本挑战中，不能切磋");
                     }
                     else
                     {
                        this.getViewComponent().clearRequestQcTip();
                        if(_QcData)
                        {
                           facade.sendNotification("CMD_LOAD_TEAM_BATTLE_ASSET",_QcData);
                        }
                     }
                  }
               }
               break;
            case "onPlayerJoinWaitingRoom":
               _loc2_ = int(param1.getBody().data && param1.getBody().data.dungeonId);
               _loc5_ = LevelModelManager.getIns().getLevelByID(_loc2_);
               if(_loc5_.isQc() || _loc5_.isXzQc())
               {
                  _QcData = param1.getBody();
               }
               break;
            case "UPDATE_SCREEN_MAN":
               getViewComponent().updateShowManRule();
               break;
            case "NF_JOIN_BATTLE_PLAYER":
               getViewComponent().onRemoveP(param1.getBody().uvo);
               break;
            case "NF_CHANGE_WEAPON_SPIRIT":
               getViewComponent().refreshWeaponSpirit(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:RequestVO = null;
         if(_QcData && _QcData.hasOwnProperty("roomId"))
         {
            _loc1_ = new RequestVO("room.waitingRoomHandler.exitWaitingRoom",{"roomId":_QcData.roomId},null);
            facade.sendNotification("cmdRequestServer",_loc1_);
         }
         super.onRemove();
      }
   }
}

