package controllers
{
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.ActivityManager;
   import com.ywxgame.models.manager.BuffSceneManager;
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.PetHorseManager;
   import com.ywxgame.models.manager.PvpMatchManager;
   import com.ywxgame.models.manager.RechargeManager;
   import com.ywxgame.models.manager.RecordUserManager;
   import com.ywxgame.models.manager.RedPacketManager;
   import com.ywxgame.models.manager.SocialManager;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.manager.UnionManager;
   import models.constants.Const;
   import models.managers.CommandModelManager;
   import models.managers.PetBrawlManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.net.SocketTeamProxy;
   import models.proxys.NewBattleHander;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import modules.chatPrivate.model.ChatPrivateProxy;
   import modules.pvpMatch.model.PvpMatchProxy;
   import modules.unionWar.model.UnionWarManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.container.TownBattleMapMediator;
   import viewers.container.uis.LoadingBattleProgressMediator;
   
   public class ServerPushMessageCmd extends SimpleCommand
   {
      
      public function ServerPushMessageCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc17_:SocketTeamProxy = null;
         var _loc2_:String = null;
         var _loc16_:int = 0;
         var _loc7_:RequestVO = null;
         var _loc15_:ChatPrivateProxy = null;
         var _loc12_:Object = null;
         var _loc9_:LevelConfigVO = null;
         var _loc13_:String = null;
         var _loc8_:Array = null;
         var _loc10_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         _loc12_ = null;
         var _loc18_:Array = null;
         var _loc14_:int = 0;
         var _loc6_:String = null;
         "cmdServerPushMessage";
         super.execute(param1);
         if(!UserModelManager.getIns().getCurretPlayerInfo())
         {
            return;
         }
         var _loc11_:Object = param1.getBody();
         SimpleTextLog.getIns().log2("Const.CMD_SERVER_PUSH_MESSAGE=" + _loc11_.type);
         Unify.log("------广播=--------" + _loc11_.type);
         try
         {
            Unify.log(JSON.stringify(_loc11_.message));
         }
         catch(e:*)
         {
         }
         if(_loc11_.type == "kicked")
         {
            CreateComponent.createAutoWarnBar("",-1,1);
            _loc17_ = facade.retrieveProxy("teamLoginSocketProxy") as SocketTeamProxy;
            if(_loc17_)
            {
               _loc17_.disconnect();
            }
         }
         else if(_loc11_.type == "onPlayerJoinWaitingRoom")
         {
            facade.sendNotification("onPlayerJoinWaitingRoom",_loc11_.message.room);
         }
         else if(_loc11_.type == "onPlayerLeaveWaitingRoom")
         {
            _loc2_ = _loc11_.message.exitPlayerId;
            facade.sendNotification("onPlayerLeaveWaitingRoom",_loc11_.message.room,_loc2_);
         }
         else if(_loc11_.type == "onPlayerChangeSeat")
         {
            facade.sendNotification("onPlayerChangeSeat",_loc11_.message);
         }
         else if(_loc11_.type == "onMasterRoom")
         {
            facade.sendNotification("onMasterRoom",_loc11_.message);
            if(_loc11_.message.roomId == null)
            {
               CreateComponent.createAutoWarnBar("你师傅退出房间");
            }
            else
            {
               CreateComponent.createAutoWarnBar("你师傅创建了师徒副本房间");
            }
         }
         else if(_loc11_.type == "onPrepareCreateOnlineCopy")
         {
            facade.sendNotification(_loc11_.type,_loc11_.message);
            PetBrawlManager.getIns().onPrepare(_loc11_);
         }
         else if(_loc11_.type == "onLoadingProgress")
         {
            facade.sendNotification(_loc11_.type,_loc11_.message);
            EventManager.emit("onLoadingProgress",_loc11_.message);
         }
         else if(_loc11_.type == "onCreateOnlineCopy")
         {
            if(facade.hasMediator("LoadingBattleProgressMediator"))
            {
               LoadingBattleProgressMediator(facade.retrieveMediator("LoadingBattleProgressMediator")).stopListenExitRoom();
            }
            facade.sendNotification("onCreateOnlineCopy");
            _loc16_ = int(_loc11_.message.dungeonId);
            CommandModelManager.goToBattle(_loc16_,1,true,1,_loc11_);
            facade.sendNotification("CMD_CLOSE_MODULE",null,"createTeam");
            facade.removeMediator("TeamViewMediator");
            facade.removeMediator("ShowTeamViewMediator");
            facade.removeMediator("CreateTeamViewMediator");
            Unify.log(_loc11_);
         }
         else if(_loc11_.type == "onCreateOnlineCopyError")
         {
            if(facade.hasMediator("LoadingBattleProgressMediator"))
            {
               LoadingBattleProgressMediator(facade.retrieveMediator("LoadingBattleProgressMediator")).stopListenExitRoom();
            }
            ApplicationFacade.getInstance().removeMediator("LoadingBattleProgressMediator");
            if(_loc11_.message.hasOwnProperty("roomId"))
            {
               _loc7_ = new RequestVO("room.waitingRoomHandler.exitWaitingRoom",{"roomId":_loc11_.message.roomId},null);
               ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc7_);
            }
            facade.sendNotification("CMD_CLOSE_MODULE",null,"closeAllModule");
            CreateComponent.createAutoWarnBar(_loc11_.message.error);
         }
         else if(_loc11_.type == "onPetPvpBtlChangeState")
         {
            PetBrawlManager.getIns().onPetPvpBtlChangeState(_loc11_);
         }
         else if(_loc11_.type == "onKickOutWaitingRoom")
         {
            facade.sendNotification("onKickOutWaitingRoom",_loc11_.message);
         }
         else if(_loc11_.type == "onPingWaitingRoom")
         {
            facade.sendNotification("onPingWaitingRoom",_loc11_.message);
         }
         else if(_loc11_.type == "onPlayerChangeStatus")
         {
            facade.sendNotification("onPlayerChangeStatus",_loc11_.message.room);
            PetBrawlManager.getIns().onPlayerChangeStatus(_loc11_);
         }
         else if(_loc11_.type == "onEnterMap")
         {
            if(facade.hasMediator("Battle") == false)
            {
               TownBattleMapMediator.list.push(_loc11_.message);
            }
            facade.sendNotification(_loc11_.type,_loc11_.message);
         }
         else if(_loc11_.type == "onExitMap")
         {
            facade.sendNotification(_loc11_.type,_loc11_.message);
         }
         else if(_loc11_.type == "onMoveMap" || _loc11_.type == "onRequestPK" || _loc11_.type == "onRequestPetPK" || _loc11_.type == "onRequestPKResult" || _loc11_.type == "onRequestPetPKResult" || _loc11_.type == "onRideHorse" || _loc11_.type == "onPetPK")
         {
            facade.sendNotification(_loc11_.type,_loc11_.message);
         }
         else if(_loc11_.type == "onPetUpgrade")
         {
            PetHorseManager.getIns().updateItemByServerPush(_loc11_.message,"AC_upgrade");
         }
         else if(_loc11_.type == "onSendChat")
         {
            facade.sendNotification("CMD_CHAT_MESSAGE",_loc11_.message);
         }
         else if(_loc11_.type == "onSendChatPrivate")
         {
            _loc15_ = facade.retrieveProxy("ChatPrivateProxy") as ChatPrivateProxy;
            _loc12_ = _loc11_.message;
            if(_loc12_.hasOwnProperty("fightId"))
            {
               _loc9_ = ItemVoManager.getIns().getLevelConfigVo(_loc12_.fightId);
               if(_loc9_)
               {
                  _loc13_ = Unify.tip(1089,_loc9_.name);
                  _loc13_ = "<rtf>\n  <text>" + _loc13_ + "</text>\n  <sprites/>\n</rtf>";
                  _loc12_.content = _loc13_;
               }
            }
            _loc15_.push(_loc11_.message);
            facade.sendNotification(Const.PUSH_CHAT_PRIVATE,_loc12_);
         }
         else if(_loc11_.type == "onQuestFinish")
         {
            _loc8_ = [];
            if(_loc11_.message is Array)
            {
               _loc8_ = _loc11_.message;
            }
            else
            {
               _loc8_.push(_loc11_.message);
            }
            _loc10_ = 0;
            while(_loc10_ < _loc8_.length)
            {
               _loc3_ = _loc8_[_loc10_];
               TaskManager.getIns().updateTask(_loc3_);
               facade.sendNotification("UPDATE_TASK_NAVIGATE",_loc3_);
               _loc10_++;
            }
         }
         else if(_loc11_.type == "onQuestNew")
         {
            TaskManager.getIns().pushTask(_loc11_.message);
            facade.sendNotification("ADD_NEW_TASK");
         }
         else if(_loc11_.type == "onRecharge")
         {
            if(UserModelManager.getIns().getCurretPlayerInfo())
            {
               UserModelManager.getIns().getCurretPlayerInfo().pointTicket = _loc11_.message.remain;
               CreateComponent.createAutoWarnBar("恭喜你充值成功");
               facade.sendNotification("UPDATE_MONEY");
               VipModelManager.getIns().setExp(_loc11_.message.total);
            }
         }
         else if(_loc11_.type == "onRechargeActivityFinish")
         {
            RechargeManager.getIns().push(_loc11_.message);
            facade.sendNotification("UPDATE_RECHARGE");
         }
         else if(_loc11_.type == "onRechargeMoneyChange")
         {
            if(UserModelManager.getIns().getCurretPlayerInfo())
            {
               if(_loc11_.message.rechargeMoney)
               {
                  UserModelManager.getIns().getCurretPlayerInfo().rechargeMoney = _loc11_.message.rechargeMoney;
                  UserModelManager.getIns().getCurretPlayerInfo().totalRechargeMoney = _loc11_.message.totalRechargeMoney;
               }
               else if(_loc11_.message.rechargeMoney2)
               {
                  UserModelManager.getIns().getCurretPlayerInfo().rechargeMoney2 = _loc11_.message.rechargeMoney2;
               }
            }
            facade.sendNotification("UPDATE_RECHARGE");
         }
         else if(_loc11_.type == "onActivityRechargePoint")
         {
            RechargeManager.getIns().initData({"actRechargePoint":_loc11_.message});
            facade.sendNotification("UPDATE_RECHARGE");
         }
         else if(_loc11_.type == "onNewMail")
         {
            facade.sendNotification("CMD_START_REQUEST_DATA",["mail"]);
            CreateComponent.createAutoWarnBar("你有新邮件");
         }
         else if(_loc11_.type == "onJoinLeague")
         {
            _loc4_ = _loc11_.message.self;
            _loc5_ = _loc11_.message.league;
            UnionManager.getIns().initData({"league":_loc4_});
            UnionManager.getIns().initMyUnion({"league":_loc5_});
            facade.sendNotification("UPDATE_UNION_JOIN_LEAVE");
            CreateComponent.createAutoWarnBar("恭喜你加入联盟" + UnionManager.getIns().myUnionInfo.name);
         }
         else if(_loc11_.type == "onExitLeague")
         {
            UnionManager.getIns().unionExit();
            facade.sendNotification("CLOSE_UNION");
            facade.sendNotification("UPDATE_UNION_JOIN_LEAVE");
            CreateComponent.createAutoWarnBar("你被踢出联盟");
         }
         else if(_loc11_.type == "onVIPUpgrade")
         {
            VipModelManager.getIns().initData(_loc11_.message.vip);
         }
         else if(_loc11_.type == "onRequestAddFriend")
         {
            SocialManager.getIns().hasNewFriendRequest = true;
            facade.sendNotification("UPDATE_SOCIAL");
         }
         else if(_loc11_.type == "onChangeSocialSetting")
         {
            SocialManager.getIns().initData(_loc11_.message);
            facade.sendNotification("UPDATE_SOCIAL_SHOW");
         }
         else if(_loc11_.type == "onPVPMatchResult")
         {
            if(_loc11_.message.code != 200)
            {
               CreateComponent.createAutoWarnBar(_loc11_.message.error);
               facade.sendNotification("PVP_TIME_CANCEL");
            }
            else
            {
               PvpMatchProxy.blacklist = _loc11_.message.targetUid;
            }
            if(_loc11_.message.battleType == 8)
            {
               PetBrawlManager.getIns().onMatch(_loc11_);
            }
         }
         else if(_loc11_.type == "onPVP2MatchResult")
         {
            if(_loc11_.message.code != 200)
            {
               CreateComponent.createAutoWarnBar(_loc11_.message.error);
               facade.sendNotification("PVP_TIME_CANCEL");
            }
         }
         else if(_loc11_.type == "onPVP2MatchBegin")
         {
            if(_loc11_.message.code != 200)
            {
               CreateComponent.createAutoWarnBar(_loc11_.message.error);
               facade.sendNotification("PVP_TIME_CANCEL");
            }
            else
            {
               facade.sendNotification("onPVP2MatchBegin");
            }
         }
         else if(_loc11_.type == "onFireworks")
         {
            facade.sendNotification("usefirework",_loc11_.message);
         }
         else if(_loc11_.type == "onJoinLeagueBossCopy" || _loc11_.type == "onExitLeagueBossCopy" || _loc11_.type == "onLeagueBossHpChange" || _loc11_.type == "onFinishLeagueBossCopy" || _loc11_.type == "onBossCopyKillRank" || _loc11_.type == "onBossCopySelfHit")
         {
            facade.sendNotification("HAND_UNION_BOSS_BATTLE",_loc11_);
         }
         else if(_loc11_.type == "onJoinWorldBossCopy" || _loc11_.type == "onExitWorldBossCopy" || _loc11_.type == "onWorldBossHpChange" || _loc11_.type == "onFinishWorldBossCopy" || _loc11_.type == "onWorldBossCopyKillRank" || _loc11_.type == "onWorldBossSelfHit")
         {
            facade.sendNotification("CMD_HAND_WROLD_BOSS_BATTLE",_loc11_);
         }
         else if(_loc11_.type == "onPVPFinish")
         {
            PvpMatchManager.getIns().initData(_loc11_.message);
            facade.sendNotification("cmdMissionComplete",_loc11_,"onPVPFinish");
         }
         else if(_loc11_.type == "onPVP2Finish")
         {
            PvpMatchManager.getIns().initData(_loc11_.message);
            facade.sendNotification("cmdMissionComplete",_loc11_,"onPVP2Finish");
         }
         else if(_loc11_.type == "onPVPVideoFinish")
         {
            facade.sendNotification("cmdMissionComplete",_loc11_,"onPVPVideoFinish");
         }
         else if(_loc11_.type == "onPetPVPFinish")
         {
            PetBrawlManager.getIns().onPetPVPFinish(_loc11_);
         }
         else if(_loc11_.type == "onAddTehuiPoint")
         {
            RechargeManager.getIns().setTehui(_loc11_.message);
            facade.sendNotification("UPDATE_MONEY");
         }
         else if(_loc11_.type == "onHaloResult")
         {
            facade.sendNotification("cmdMissionComplete",_loc11_,"onHaloResult");
         }
         else if(_loc11_.type == "onRedPacketRecharge")
         {
            RedPacketManager.getIns().pushRecharge(_loc11_.message);
         }
         else if(_loc11_.type == "onRedPacketConsume")
         {
            RedPacketManager.getIns().pushConsume(_loc11_.message);
         }
         else if(_loc11_.type == "onBaoquanChange")
         {
            RechargeManager.getIns().initBaoquan(_loc11_.message);
            facade.sendNotification("UPDATE_BAOQUAN");
         }
         else if(_loc11_.type == "onSceneBuffChange")
         {
            BuffSceneManager.getIns().initData(_loc11_.message.buffs);
            facade.sendNotification("UPDATE_BUFF");
            Unify.alert(969);
         }
         else if(_loc11_.type == "onCopyAbnormal")
         {
            Unify.log(_loc11_.type + "-----------");
            Unify.log(_loc11_);
            _loc17_ = facade.retrieveProxy("teamLoginSocketProxy") as SocketTeamProxy;
            if(_loc17_)
            {
               _loc17_.disconnect();
            }
            _loc12_ = _loc11_.message;
            if(_loc12_.code == 200)
            {
               return;
            }
            SimpleTextLog.getIns().log("onCopyAbnormal",JSON.stringify(_loc11_));
            facade.sendNotification("cmdMissionComplete",_loc11_,"onCopyAbnormal");
         }
         else if(_loc11_.type == "onBanChat")
         {
            Unify.alert(0,"你被禁言了");
         }
         else if(_loc11_.type == "onActivityConsumeChange")
         {
            RechargeManager.getIns().initData({"activityConsumeTicket":_loc11_.message});
         }
         else if(_loc11_.type == "onActivityRechargeChange")
         {
            RechargeManager.getIns().initData({"activityRechargeTicket":_loc11_.message});
         }
         else if(_loc11_.type == "onRebirthFinish")
         {
            NewBattleHander.getIns().onRebirthFinish(_loc11_.message);
         }
         else if(_loc11_.type == "onLeagueWarFinish")
         {
            UnionWarManager.getIns().onLeagueWarFinish(_loc11_.message);
         }
         else if(_loc11_.type == "onBroadcast")
         {
            _loc18_ = _loc11_.message.msg.split("*");
            _loc14_ = 3;
            _loc6_ = _loc18_[0];
            if(_loc18_.length > 1)
            {
               _loc14_ = int(_loc18_[1]);
            }
            CreateComponent.createAutoWarnBar(_loc18_[0],_loc14_);
         }
         else if(_loc11_.type == "onPetPvpBtlExit")
         {
            if(_loc11_.message.code != 200)
            {
               CreateComponent.createAutoWarnBar(_loc11_.message.error);
            }
            PetBrawlManager.getIns().onPetPvpBtlExit();
         }
         else if(_loc11_.type == "onSendLwChat")
         {
            EventManager.emit("onSendLwChat",_loc11_.message);
         }
         else if(_loc11_.type == "onActivityDropAdd")
         {
            ActivityManager.getIns().updateData({"actInfoSer":_loc11_.message});
         }
         else if(_loc11_.type == "onSmallRechargeActFinish")
         {
            RecordUserManager.getIns().updateSmallRecharge(_loc11_.message);
            facade.sendNotification("UPDATE_RECHARGE");
         }
      }
      
      private function stopListenExitRoom() : void
      {
      }
   }
}

