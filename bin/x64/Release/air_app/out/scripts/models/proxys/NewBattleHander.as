package models.proxys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.proxy.SkillProxy;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.SimulateServerFrame;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.manager.ActivityManager;
   import controllers.battle.pk.PlayPvpVideoCmd;
   import controllers.battle.qc.QCOnServerFrame;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import localfix.LocalCyclicTrialUI;
   import models.managers.BattleModelManager;
   import models.managers.CGModelManager;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import models.net.CopyHandlerURL;
   import models.net.SocketTeamProxy;
   import models.vo.BattleLevelParam;
   import models.vo.GateWayParam;
   import models.vo.LevelResultParam;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.patterns.facade.Facade;
   
   public class NewBattleHander extends Singleton
   {
      
      private var _createResponse:Object;
      
      private var _levelParam:BattleLevelParam;
      
      private var gateParam:GateWayParam;
      
      private var ismuli:Boolean;
      
      private var videoJson:Object;
      
      private var _boss:Vector.<UserVOBase>;
      
      private var _currScore:Number;
      
      private var _isEnding:Boolean;
      
      private var istoNext:Boolean;
      
      private var _next:Boolean;
      
      private var _onCopyAbnormal:Boolean;
      
      private var _closeTimeOut:uint;
      
      private var _loaded:Boolean;
      
      private var bossMaxCount:int;
      
      private var _forceEnd:Boolean;
      
      private var needReport:Boolean;
      
      public function NewBattleHander()
      {
         super();
      }
      
      public static function getIns() : NewBattleHander
      {
         return Singleton.getIns(NewBattleHander);
      }
      
      public function get currScore() : Number
      {
         return _currScore;
      }
      
      private function get facade() : Facade
      {
         return ApplicationFacade.getInstance();
      }
      
      public function create(param1:Boolean = false) : void
      {
         _boss = new Vector.<UserVOBase>();
         videoJson = null;
         this.istoNext = param1;
         var _loc3_:String = "scene.rebirthTowerHandler.openChallenge";
         var _loc2_:RequestVO = new RequestVO(_loc3_,{"rnd":BattleModelManager.getIns().getRandom("")},null,onCreate);
         _loc2_.loading = true;
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc2_);
         _onCopyAbnormal = false;
         _loaded = false;
         _forceEnd = false;
      }
      
      private function onCreate(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         if(param1.code == 200)
         {
            _createResponse = param1;
            ismuli = param1.isOnline;
            this.needReport = true;
            if(param1.hasOwnProperty("needReport"))
            {
               this.needReport = param1.needReport;
            }
            if(!ismuli)
            {
               _loc3_ = int(param1.dungeonId);
               _loc2_ = param1.userdata;
               param1.message = {"playerInfos":[_loc2_]};
               CommandModelManager.goToBattle(_loc3_,1,true,1,param1);
            }
         }
         else if(this.istoNext)
         {
            facade.sendNotification("nfLoadingAssetscomplete");
            this.onExit(null);
         }
      }
      
      public function initMonster(param1:RoleConfigVO) : void
      {
         var _loc2_:Object = null;
         var _loc5_:Object = null;
         var _loc3_:Object = CGModelManager.getIns().getConfigVoByIdLocal(_levelParam.Config.id,"MonsterCyclicTrial","1");
         if(_loc3_.monsterId == param1.id)
         {
            for(var _loc6_ in _loc3_)
            {
               try
               {
                  param1[_loc6_] = _loc3_[_loc6_];
               }
               catch(error:Error)
               {
                  trace("error",error);
               }
            }
         }
         else
         {
            _loc5_ = CGModelManager.getIns().getTableByName("MonsterCyclicTrial1");
            for each(var _loc4_:Object in _loc5_)
            {
               if(_loc4_.dungeonId == _levelParam.Config.id && _loc4_.monsterId == param1.id)
               {
                  _loc2_ = _loc4_;
                  break;
               }
            }
            if(_loc2_)
            {
               for(_loc6_ in _loc2_)
               {
                  try
                  {
                     param1[_loc6_] = _loc2_[_loc6_];
                  }
                  catch(error:Error)
                  {
                     trace("error",error);
                  }
               }
               SimpleTextLog.getIns().log2("MonsterCyclicTrial1",_loc2_.name);
            }
         }
         _isEnding = false;
         if(bossMaxCount == 0)
         {
            _loc3_ = CGModelManager.getIns().getConfigVoByIdLocal(1,"CyclicTrial","1");
            if(_loc3_)
            {
               bossMaxCount = _loc3_.cyclicMonsterNum || 1;
            }
         }
         bossMaxCount;
      }
      
      public function load(param1:BattleLevelParam) : void
      {
         var _loc3_:int = 0;
         var _loc2_:UserVO = null;
         this._levelParam = param1;
         _loc3_ = 0;
         while(_loc3_ < param1.users.length)
         {
            _loc2_ = UserVO(param1.users[_loc3_]);
            _loc3_++;
         }
         ApplicationFacade.getInstance().sendNotification("CMD_LOAD_BATTLE_ASSET",param1);
      }
      
      public function loadComplete() : void
      {
         if(LocalCyclicTrialUI.begin(this._levelParam,this.loadComplete))
         {
            return;
         }
         _loaded = true;
         SimpleTextLog.getIns().log2("loadComplete",videoJson,ismuli);
         if(_onCopyAbnormal)
         {
            close();
            return;
         }
         BattleModelManager.getIns().buildDrops(null);
         if(!videoJson)
         {
            if(ismuli)
            {
               ApplicationFacade.getInstance().sendNotification("cmdLoginServerTeam",_levelParam.Response);
            }
            else
            {
               ApplicationFacade.getInstance().sendNotification("cmdCreateBattle",_levelParam);
            }
         }
         else
         {
            ApplicationFacade.getInstance().sendNotification("cmdCreateBattle",_levelParam);
         }
      }
      
      public function next(param1:GateWayParam) : void
      {
         this.gateParam = param1;
         end(onNext,0,onMulitNext);
      }
      
      private function onNext(param1:Object) : void
      {
         GameFrame.battleModelManager.removeMapResource();
         CommandModelManager.exitBattle(this.gateParam);
         facade.sendNotification("nfLoadingAssets",[0,0,0]);
         this.gateParam = null;
         if(param1.code == 200)
         {
            this.create(true);
         }
      }
      
      public function end(param1:Function, param2:Number, param3:Function = null) : void
      {
         var _loc6_:Object = null;
         var _loc8_:SocketTeamProxy = null;
         var _loc5_:Object = null;
         var _loc4_:RequestVO = null;
         if(videoJson || _isEnding)
         {
            return;
         }
         _isEnding = true;
         CommandModelManager.pause();
         var _loc7_:String = "scene.rebirthTowerHandler.endChallenge";
         if(isNaN(param2))
         {
            param2 = 1;
         }
         if(ismuli)
         {
            _loc7_ = CopyHandlerURL.get_battleExit();
            _loc6_ = {
               "battleResult":(param2 > 0 ? 4 : 5),
               "playerInfo":[],
               "data":[],
               "frameNum":QCOnServerFrame.cliCurrFrame,
               "bossHp":param2
            };
            _loc8_ = facade.retrieveProxy("teamLoginSocketProxy") as SocketTeamProxy;
            if(_loc8_)
            {
               _loc8_.request(_loc7_,_loc6_,param3);
            }
         }
         else
         {
            _loc5_ = {"bossHp":param2};
            if(this.needReport)
            {
               _loc5_.frames = this.getFrames();
               _loc5_.cg = ModelManager.CurrCg;
            }
            _loc4_ = new RequestVO(_loc7_,_loc5_,onEnd,param1);
            _loc4_.loading = true;
            ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc4_);
         }
      }
      
      public function getFrames() : Array
      {
         var _loc1_:SimulateServerFrame = SimulateServerFrame.getIns();
         return _loc1_.frames;
      }
      
      private function onMulitNext(param1:Object) : void
      {
         _next = true;
         facade.removeProxy("teamLoginSocketProxy");
      }
      
      private function getBossHp() : Number
      {
         var _loc2_:int = 0;
         var _loc1_:Number = bossMaxCount;
         if(_boss)
         {
            _loc2_ = 0;
            while(_loc2_ < _boss.length)
            {
               _loc1_ -= 1 - _boss[_loc2_].hp / _boss[_loc2_].allhpMax;
               _loc2_++;
            }
         }
         return MathUtils.decimal(_loc1_ / bossMaxCount,4);
      }
      
      public function quit() : void
      {
         end(onSingleFinish,getBossHp(),removeTeamSocket);
      }
      
      private function onSingleFinish(param1:*) : void
      {
         try
         {
            _currScore = param1.rebirthTower.score;
         }
         catch(error:Error)
         {
            _currScore = 0;
         }
         var _loc3_:int = _levelParam.Config.id;
         var _loc2_:LevelResultParam = new LevelResultParam(getBossHp() == 0,GameFrame.time,0,0,0,0,_loc3_,LevelResultParam.QUIT,GameFrame.battleModelManager.useMagicWeaponCnt,GameFrame.battleModelManager.killMonsterCnt,GameFrame.battleModelManager.useBossCardCnt,"newbattlehander");
         _levelParam.isSettle = true;
         ApplicationFacade.getInstance().sendNotification("CMD_GAMEOVER",_loc2_);
      }
      
      private function removeTeamSocket(param1:Object) : void
      {
         facade.removeProxy("teamLoginSocketProxy");
      }
      
      private function onEnd(param1:*) : void
      {
         if(param1.code == 200)
         {
            try
            {
               _currScore = param1.rebirthTower.score;
            }
            catch(error:Error)
            {
               _currScore = 0;
            }
            SimpleTextLog.getIns().log("ActivityManager.getIns().updateCyclicTria",JSON.stringify(param1));
            ActivityManager.getIns().updateCyclicTrial(param1);
         }
      }
      
      public function exit(param1:Boolean = false) : void
      {
         if(param1 && !_forceEnd)
         {
            _forceEnd = true;
            this._isEnding = false;
         }
         if(videoJson)
         {
            onExit(null);
         }
         else
         {
            this.fail();
         }
         _levelParam.isSettle = true;
      }
      
      private function onExit(param1:Object) : void
      {
         if(param1 && param1.code == 200)
         {
         }
         CommandModelManager.exitBattle();
         CommandModelManager.gtoToLastTown(17);
         facade.removeProxy("teamLoginSocketProxy");
      }
      
      public function playVideo(param1:String = "100_r3_rebirth_suc") : void
      {
         if(!param1)
         {
            return;
         }
         var _loc2_:RequestVO = new RequestVO("copyReport.copyReportHandler.getReport",{"reportId":param1});
         _loc2_.alwaycallBackFunc = onGetRepot;
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function onGetRepot(param1:Object) : void
      {
         var res:Object = param1;
         var error:Boolean = false;
         if(res.code == 200)
         {
            if(res.hasOwnProperty("report"))
            {
               if(res.report.hasOwnProperty("cg"))
               {
                  CGModelManager.isUse = res.report.cg != ModelManager.CurrCg;
                  if(CGModelManager.isUse && !CGModelManager.getIns().hasCg(res.report.cg))
                  {
                     ApplicationFacade.getInstance().sendNotification("nfLoadingAssets",[0,0,0]);
                     CGModelManager.getIns().loadCg(res.report.cg,function():void
                     {
                        play(res,CGModelManager.isUse);
                     });
                     return;
                  }
               }
            }
         }
         if(error)
         {
            CreateComponent.createAutoWarnBar("已过期！");
            return;
         }
         if(res.code == 200)
         {
            this.play(res,CGModelManager.isUse);
         }
         else
         {
            CreateComponent.createAutoWarnBar("已过期！");
         }
      }
      
      public function play(param1:Object, param2:Boolean) : void
      {
         var _loc9_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:Object = null;
         var _loc7_:Object = null;
         var _loc8_:Object = null;
         _boss = new Vector.<UserVOBase>();
         this.videoJson = param1;
         var _loc4_:Boolean = false;
         _loc9_ = 0;
         while(_loc9_ < param1.report.sceneInfo.playerInfo.length)
         {
            _loc5_ = param1.report.sceneInfo.playerInfo[_loc9_];
            if(_loc5_)
            {
               _loc5_.isVideo = true;
            }
            _loc9_++;
         }
         param1.report.battleType = int(param1.report.battleType);
         var _loc3_:int = 0;
         _loc3_ = int(param1.report.copyId);
         _loc6_ = {
            "isRobot":false,
            "roomId":-1,
            "isVideo":true,
            "isSingleVideo":true,
            "players":param1.report.sceneInfo.playerInfo,
            "playerInfos":param1.report.sceneInfo.playerInfo,
            "frames":param1.report.frames,
            "dungeonInfo":{},
            "data":{
               "dungeonId":_loc3_,
               "battleType":param1.report.battleType
            },
            "dungeonId":_loc3_
         };
         QCOnServerFrame.BU_Frame = false;
         if(_loc6_.frames && _loc6_.frames.length > 0)
         {
            _loc7_ = _loc6_.frames[_loc6_.frames.length - 1];
            _loc8_ = _loc6_.frames[_loc6_.frames.length - 2];
            if(_loc7_.currFrame == _loc8_.currFrame)
            {
               _loc6_.frames.pop();
            }
            _loc4_ = true;
            CommandModelManager.goToBattle(_loc3_,1,true,1,{"message":_loc6_});
            if(param2)
            {
               CGModelManager.isUse = true;
            }
         }
         else
         {
            CreateComponent.createAutoWarnBar("没战斗内容");
         }
         PlayPvpVideoCmd.data = _loc6_;
         PlayPvpVideoCmd.lastFrame = param1.report.frames[param1.report.frames.length - 1].currFrame;
         SimpleTextLog.getIns().log2("\tPlayPvpVideoCmd.lastFrame",PlayPvpVideoCmd.lastFrame);
      }
      
      public function rePlay() : void
      {
         this.create();
      }
      
      public function fail() : void
      {
         end(onSingleFinish,getBossHp(),removeTeamSocket);
         _levelParam.isSettle = true;
         if(!ismuli && !videoJson)
         {
            CommandModelManager.pause();
         }
      }
      
      public function playVideoComplete() : void
      {
         if(!videoJson)
         {
            return;
         }
         var _loc3_:int = _levelParam.Config.id;
         var _loc2_:Boolean = videoJson.report.playerResult[0].result == 5;
         var _loc1_:LevelResultParam = new LevelResultParam(_loc2_,GameFrame.time,0,0,0,0,_loc3_,videoJson.report.battleType,0,0,0,"playVideoComplete");
         _loc1_.video = true;
         _currScore = 0;
         ApplicationFacade.getInstance().sendNotification("CMD_GAMEOVER",_loc1_);
         _levelParam.isSettle = true;
      }
      
      public function setBoss(param1:UserVOBase) : void
      {
         LocalCyclicTrialUI.boss(param1);
         _boss.push(param1);
      }
      
      public function removeBoss(param1:UserVOBase) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _boss.length)
         {
            if(_boss[_loc2_].Id == param1.Id)
            {
               _boss.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
      }
      
      public function onRebirthFinish(param1:Object) : void
      {
         SimpleTextLog.getIns().log2("onRebirthFinish=",JSON.stringify(param1));
         ActivityManager.getIns().updateCyclicTrial({"rebirthTower":param1});
         if(_next)
         {
            _next = false;
            onNext({"code":200});
            return;
         }
         try
         {
            _currScore = param1.score;
         }
         catch(error:Error)
         {
            _currScore = 0;
         }
         var _loc4_:Boolean = param1.result == 1;
         var _loc3_:int = _levelParam.Config.id;
         var _loc2_:LevelResultParam = new LevelResultParam(_loc4_,GameFrame.time,0,0,0,0,_loc3_,LevelResultParam.QUIT,GameFrame.battleModelManager.useMagicWeaponCnt,GameFrame.battleModelManager.killMonsterCnt,GameFrame.battleModelManager.useBossCardCnt,"onRebirthFinish");
         _levelParam.isSettle = true;
         ApplicationFacade.getInstance().sendNotification("CMD_GAMEOVER",_loc2_);
      }
      
      public function getType() : String
      {
         if(videoJson)
         {
            return "rank";
         }
         return null;
      }
      
      public function onCopyAbnormal() : void
      {
         _onCopyAbnormal = true;
         close();
      }
      
      private function close() : void
      {
         if(ManResourceManager.getIns().isAllReady && SkillProxy.getSkillParamIsAllReady() && _loaded)
         {
            facade.sendNotification("nfLoadingAssetscomplete");
            CommandModelManager.exitBattle();
            CommandModelManager.gtoToLastTown();
            clearTimeout(this._closeTimeOut);
         }
         else
         {
            this._closeTimeOut = setTimeout(__close,200);
         }
      }
      
      private function __close() : void
      {
         close();
      }
   }
}

