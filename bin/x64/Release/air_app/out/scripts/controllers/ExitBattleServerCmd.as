package controllers
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.BuffSceneManager;
   import controllers.battle.qc.QCOnServerFrame;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import flash.utils.setTimeout;
   import localfix.LocalDailyFourUI;
   import localfix.LocalDailyUI;
   import localfix.LocalDemonTowerUI;
   import localfix.LocalPetTrialUI;
   import localfix.LocalStarMazeUI;
   import models.GameData;
   import models.managers.CommandModelManager;
   import models.managers.VipModelManager;
   import models.net.CopyHandlerURL;
   import models.net.LoginSocketProxy;
   import models.net.SocketTeamProxy;
   import models.vo.BattleLevelParam;
   import models.vo.GateWayParam;
   import models.vo.LevelResultParam;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import models.vo.module.VIPVo;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ExitBattleServerCmd extends SimpleCommand
   {
      
      private var _levelParam:BattleLevelParam;
      
      private var gate:GateWayParam;
      
      private var inter:uint;
      
      private var _s:Boolean;
      
      public function ExitBattleServerCmd()
      {
         super();
         "cmdExitBattleServer";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc12_:String = null;
         var _loc4_:Object = null;
         var _loc13_:RequestVO = null;
         var _loc8_:int = 0;
         var _loc5_:UserVO = null;
         var _loc6_:SocketTeamProxy = null;
         super.execute(param1);
         gate = param1.getBody().gate;
         var _loc2_:LevelResultParam = param1.getBody().result;
         var _loc7_:* = param1.getBody().type;
         _levelParam = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
         if(LocalStarMazeUI.exit(this._levelParam,param1.getBody().result,this.onC))
         {
            return;
         }
         if(LocalDailyFourUI.exit(this._levelParam,param1.getBody().result,this.onC))
         {
            return;
         }
         if(LocalDemonTowerUI.exit(this._levelParam,param1.getBody().result,this.onC))
         {
            return;
         }
         if(LocalPetTrialUI.exit(this._levelParam,param1.getBody().result,this.onC))
         {
            return;
         }
         if(!_levelParam)
         {
            throw new Error("CreateBattleCmd.body参数不对");
         }
         if(GameData.isDevelopLocal)
         {
            var offlineExitProxy:LoginSocketProxy = facade.retrieveProxy("LoginSocketProxy") as LoginSocketProxy;
            if(!offlineExitProxy || !offlineExitProxy.connected)
            {
               CreateComponent.createAutoWarnBar("本地服务连接中断，请重连后重试；通关结果尚未确认");
               return;
            }
         }
         if(!_loc2_)
         {
            if(_levelParam.save["_offlineRequestPending"])
            {
               if(gate)
               {
                  _levelParam.save["_offlineExitNotification"] = gate;
               }
               return;
            }
            _levelParam.save["_offlineRequestPending"] = true;
            _levelParam.save["_offlineRequestKind"] = "abandon";
            _loc13_ = new RequestVO("scene.copyHandler.abandonSingleCopy",{
               "mid":_levelParam.Config.id,
               "rnd":_levelParam.ServerRand ^ _levelParam.MyRand
            },null,onC);
            _loc13_.isErrorBack = false;
            facade.sendNotification("cmdRequestServer",_loc13_);
            return;
         }
         var _loc3_:int = _levelParam.score;
         var _loc9_:VIPVo = VipModelManager.getIns().vipVo;
         if(_loc9_ && _loc9_.id > 0)
         {
            _loc3_ += Math.ceil(_loc3_ * _loc9_.flsIntegral);
         }
         _loc12_ = "scene.copyHandler.finishSingleCopy";
         _loc4_ = {
            "win":_loc2_.win,
            "rnd":_levelParam.ServerRand ^ _levelParam.MyRand,
            "star":_loc2_.star,
            "starInfo":_loc2_.starInfo,
            "sceneBuffScore":_loc3_,
            "maxCombo":_loc2_.hitComboMax,
            "killMonsterCnt":_loc2_.killMonsterCnt,
            "useMagicWeaponCnt":_loc2_.useMagicWeaponCnt,
            "useBossCardCnt":_loc2_.useBossCardCnt
         };
         if(_levelParam.Config.countdownMode > 0)
         {
            _loc12_ = "scene.demonTowerHandler.endChallenge";
            _loc4_ = {
               "win":0,
               "maxCombo":_loc2_.hitComboMax,
               "killMonsterCnt":_loc2_.killMonsterCnt,
               "useMagicWeaponCnt":_loc2_.useMagicWeaponCnt,
               "useBossCardCnt":_loc2_.useBossCardCnt
            };
         }
         if(_levelParam.Config.isNewSkyTree() > 0)
         {
            _loc12_ = "scene.copyHandler.endDungeonWing";
            _loc4_ = {
               "win":0,
               "maxCombo":_loc2_.hitComboMax,
               "killMonsterCnt":_loc2_.killMonsterCnt,
               "useMagicWeaponCnt":_loc2_.useMagicWeaponCnt,
               "useBossCardCnt":_loc2_.useBossCardCnt
            };
         }
         var _loc11_:Boolean = true;
         var _loc10_:BattleLevelParam = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
         if(_loc10_ && _loc10_.isCard)
         {
            if(_loc10_.isPreview)
            {
               _loc11_ = false;
            }
         }
         else if(_loc10_ && (_loc10_.isPvP || _loc10_.isPvP2))
         {
            _loc11_ = false;
         }
         else if(_loc10_ && _loc10_.Config.isTeacher())
         {
            _loc11_ = false;
         }
         else if(_levelParam.isMultiplayer && _loc10_ && _loc10_.Config.isHalo())
         {
            _loc11_ = false;
         }
         if(_loc11_)
         {
            _loc13_ = new RequestVO(_loc12_,_loc4_,onC);
            if(_loc12_ == "scene.copyHandler.finishSingleCopy")
            {
               _loc13_.callBackFunc = null;
               _loc13_.alwaycallBackFunc = onC;
               _loc13_.isErrorBack = false;
               _levelParam.save["_offlineRequestPending"] = true;
               _levelParam.save["_offlineRequestKind"] = "finish";
            }
            facade.sendNotification("cmdRequestServer",_loc13_);
         }
         if(_levelParam.isMultiplayer != false)
         {
            if(_levelParam.isPvPRobot)
            {
               _loc12_ = "scene.pvpHandler.robotPVPFinish";
               _loc4_ = {
                  "win":(_loc2_.win ? 1 : 0),
                  "name":GameFrame.battleModelManager.levelInfo.users[1].name,
                  "entityId":GameFrame.battleModelManager.levelInfo.users[1].entityId
               };
               _loc13_ = new RequestVO(_loc12_,_loc4_,onCPvPRobot);
               facade.sendNotification("cmdRequestServer",_loc13_);
            }
            else
            {
               _loc12_ = CopyHandlerURL.get_battleExit();
               _loc4_ = {
                  "battleResult":_loc2_.mutilResult,
                  "playerInfo":[],
                  "data":[],
                  "frameNum":QCOnServerFrame.cliCurrFrame
               };
               _loc8_ = 0;
               while(_loc8_ < _levelParam.users.length)
               {
                  _loc5_ = UserVO(_levelParam.users[_loc8_]);
                  if(_loc5_)
                  {
                     _loc4_.playerInfo.push({
                        "playerId":_levelParam.users[_loc8_].userId,
                        "hp":_levelParam.users[_loc8_].hp,
                        "isme":_levelParam.users[_loc8_].isMe,
                        "campId":_levelParam.users[_loc8_].campId,
                        "dead":_levelParam.users[_loc8_].dead,
                        "exit":_levelParam.users[_loc8_].exit,
                        "from":_loc2_.from
                     });
                  }
                  if(_levelParam.Config.isHalo())
                  {
                     if(_loc5_ && _loc5_.haloResult)
                     {
                        _loc4_.data.push(_loc5_.haloResult);
                     }
                     else
                     {
                        _loc4_.data.push(null);
                     }
                  }
                  _loc8_++;
               }
               _loc6_ = facade.retrieveProxy("teamLoginSocketProxy") as SocketTeamProxy;
               if(_loc6_)
               {
                  _loc6_.request(_loc12_,_loc4_,onC);
                  if(_levelParam.Config.isTeacher() && _loc7_ != "back")
                  {
                     this.inter = setInterval(this.onSocketClose,100);
                  }
               }
               SimpleTextLog.getIns().log2("ExitBattleServerCmd.route=" + _loc12_);
               if(_levelParam.isPvPVideo)
               {
                  facade.sendNotification("cmdServerPushMessage",{
                     "type":"onPVPVideoFinish",
                     "message":{"result":_loc2_},
                     "isVideo":true
                  });
               }
            }
         }
      }
      
      private function onSocketClose() : void
      {
         var _loc1_:SocketTeamProxy = facade.retrieveProxy("teamLoginSocketProxy") as SocketTeamProxy;
         if(_loc1_ && _loc1_.connected == false || !_loc1_)
         {
            clearInterval(this.inter);
            setTimeout(this.sendMissonComplete,500);
         }
      }
      
      private function sendMissonComplete() : void
      {
         facade.sendNotification("cmdMissionComplete",null,"onFinishTeacherCopy");
      }
      
      private function onCPvPRobot(param1:Object) : void
      {
         if(param1.code != 200)
         {
            throw new Error(JSON.stringify(param1));
         }
         facade.sendNotification("cmdServerPushMessage",{
            "type":"onPVPFinish",
            "message":param1.data
         });
      }
      
      private function onC(param1:Object) : void
      {
         LocalDailyUI.afterExit(param1,this._levelParam);
         var offlineWasAbandon:Boolean = _levelParam.save["_offlineRequestKind"] == "abandon";
         _levelParam.save["_offlineRequestPending"] = false;
         delete _levelParam.save["_offlineRequestKind"];
         if(!param1 || param1.code != 200)
         {
            CreateComponent.createAutoWarnBar(offlineWasAbandon ? "退出关卡失败，请重试" : "通关进度未保存，请重新进入关卡");
            return;
         }
         _levelParam.isSettle = true;
         if(GameData.isDevelopLocal && !this._s)
         {
            var offlineExitArgs:Array = _levelParam.save["_offlineExitArgs"] as Array;
            var offlineWorld:Boolean = Boolean(_levelParam.save["_offlineGoWorld"]);
            var offlineScene:Object = _levelParam.save["_offlineEnterSceneBody"];
            var offlineExitGate:GateWayParam = _levelParam.save["_offlineExitNotification"] as GateWayParam;
            delete _levelParam.save["_offlineExitArgs"];
            delete _levelParam.save["_offlineGoWorld"];
            delete _levelParam.save["_offlineEnterSceneBody"];
            delete _levelParam.save["_offlineExitNotification"];
            if(offlineExitArgs || offlineWorld || offlineScene || offlineExitGate)
            {
               this._s = true;
               facade.removeProxy("teamLoginSocketProxy");
               if(GameFrame.battleModelManager.levelInfo !== _levelParam)
               {
                  return;
               }
               if(param1.hasOwnProperty("buffs"))
               {
                  BuffSceneManager.getIns().initData(param1.buffs);
               }
               if(offlineWorld)
               {
                  CommandModelManager.goToWorld();
               }
               else
               {
                  if(offlineExitArgs)
                  {
                     CommandModelManager.exitBattle(offlineExitArgs[0],offlineExitArgs[1],offlineExitArgs[2],offlineExitArgs[3],offlineExitArgs[4]);
                  }
                  else if(offlineExitGate)
                  {
                     facade.sendNotification("cmdExitBattle",offlineExitGate);
                  }
                  if(offlineScene)
                  {
                     facade.sendNotification("cmdEnterScene",offlineScene);
                  }
               }
               var portalGate:GateWayParam = _levelParam.save["_offlinePortalGate"] as GateWayParam;
               if(portalGate)
               {
                  delete _levelParam.save["_offlinePortalGate"];
                  facade.sendNotification("CMD_EXIT_BATTLE_TO_OTHER_BATTLE_SERVER",portalGate);
               }
               return;
            }
         }
         if(_levelParam.isPvP || this._s)
         {
            return;
         }
         if(_levelParam.Config.isHalo())
         {
            return;
         }
         if(gate)
         {
            facade.sendNotification("cmdExitBattle",gate);
         }
         if(param1.hasOwnProperty("buffs"))
         {
            BuffSceneManager.getIns().initData(param1.buffs);
         }
         this._s = true;
         facade.removeProxy("teamLoginSocketProxy");
      }
   }
}

