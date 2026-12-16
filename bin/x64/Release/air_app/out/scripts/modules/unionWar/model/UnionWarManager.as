package modules.unionWar.model
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.model.proxy.SkillProxy;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.tile.model.ObjectLayerVO;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.UnionManager;
   import controllers.battle.pk.PlayPvpVideoCmd;
   import controllers.battle.qc.QCOnServerFrame;
   import flash.geom.Matrix;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.managers.BattleModelManager;
   import models.managers.CGModelManager;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.net.CopyHandlerURL;
   import models.net.SocketTeamProxy;
   import models.vo.BattleLevelParam;
   import models.vo.GateWayParam;
   import models.vo.LevelResultParam;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.patterns.facade.Facade;
   import viewers.container.BattleMapBase;
   
   public class UnionWarManager extends Singleton
   {
      
      public var campInfo:Object;
      
      private var _cfg:Object;
      
      private var _fortCfg:Object;
      
      private var videoJson:Object;
      
      private var ismuli:Boolean;
      
      private var _loaded:Boolean;
      
      private var _levelParam:BattleLevelParam;
      
      private var _isEnding:Boolean;
      
      private var isSmall:Boolean;
      
      private var _currBattleType:int = -1;
      
      private var _mapMatrix:Matrix;
      
      private var _fortId:int;
      
      private var _closeTimeOut:uint;
      
      private var _onCopyAbnormal:Boolean;
      
      public function UnionWarManager()
      {
         super();
         _mapMatrix = new Matrix();
      }
      
      public static function getIns() : UnionWarManager
      {
         return Singleton.getIns(UnionWarManager);
      }
      
      public function get fortId() : int
      {
         return _fortId;
      }
      
      public function get currBattleType() : int
      {
         return _currBattleType;
      }
      
      public function get mapMatrix() : Matrix
      {
         return _mapMatrix;
      }
      
      public function get curSession() : int
      {
         return UnionManager.getIns().unionWarVo.curSession - 1;
      }
      
      public function get myCamp() : int
      {
         return UnionManager.getIns().unionWarVo.myCamp;
      }
      
      private function get facade() : Facade
      {
         return ApplicationFacade.getInstance();
      }
      
      public function getUnionWarFortPosById(param1:int) : *
      {
         if(!_cfg)
         {
            _cfg = ItemVoManager.getIns().getConfigJsonByName("UnionWarFortPos");
         }
         if(param1 == 0)
         {
            return _cfg;
         }
         return _cfg;
      }
      
      public function getUnionWarFortById(param1:int) : *
      {
         if(!_fortCfg)
         {
            _fortCfg = ItemVoManager.getIns().getConfigJsonByName("UnionWarFort");
         }
         if(param1 == 0)
         {
            return _fortCfg;
         }
         return _fortCfg[param1];
      }
      
      public function applyLeagueWar(param1:Function) : void
      {
         var _loc3_:String = "league.leagueHandler.applyLeagueWar";
         var _loc2_:RequestVO = new RequestVO(_loc3_,{},null,param1);
         _loc2_.loading = true;
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      public function getCampVoteInfo(param1:Function) : void
      {
         var _loc3_:String = "leagueWar.leagueWarHandler.getCampVoteInfo";
         var _loc2_:RequestVO = new RequestVO(_loc3_,{},null,param1);
         _loc2_.loading = true;
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      public function campaignLeagueWar(param1:Function) : void
      {
         var cb:Function = param1;
         var route:String = "league.leagueHandler.campaignLeagueWar";
         var r:RequestVO = new RequestVO(route,{},null,function(param1:Object):void
         {
            if(param1.code == 200)
            {
               UnionManager.getIns().myUnionInfo.unionMemberSelfVo.leagueWarCampaign = 1;
            }
            cb(param1);
         });
         r.loading = true;
         facade.sendNotification("cmdRequestServer",r);
      }
      
      public function voteLeagueWar(param1:Object, param2:Function) : void
      {
         var votes:Object = param1;
         var cb:Function = param2;
         var route:String = "league.leagueHandler.voteLeagueWar";
         var r:RequestVO = new RequestVO(route,{"vote":votes},null,function(param1:Object):void
         {
            if(param1.code == 200)
            {
               UnionManager.getIns().myUnionInfo.unionMemberSelfVo.leagueWarVote = 1;
            }
            cb(param1);
         });
         r.loading = true;
         facade.sendNotification("cmdRequestServer",r);
      }
      
      public function setLeagueWarStaff(param1:Object, param2:Function) : void
      {
         var staff:Object = param1;
         var cb:Function = param2;
         var route:String = "leagueWar.leagueWarHandler.setLeagueWarStaff";
         var r:RequestVO = new RequestVO(route,{"staff":staff},null,function(param1:Object):void
         {
            if(param1.code == 200)
            {
               UnionManager.getIns().myUnionInfo.unionMemberSelfVo.leagueWarVote = param1.leagueWarVote;
            }
            cb(param1);
         });
         r.loading = true;
         facade.sendNotification("cmdRequestServer",r);
      }
      
      public function getLeagueWarChat(param1:int, param2:int, param3:int, param4:Function) : void
      {
         var _loc6_:String = "league.leagueHandler.getLeagueWarChat";
         var _loc5_:RequestVO = new RequestVO(_loc6_,{
            "type":param1,
            "page":param2,
            "size":param3
         },null,param4);
         _loc5_.loading = true;
         facade.sendNotification("cmdRequestServer",_loc5_);
      }
      
      public function addLeagueWarChat(param1:String, param2:int, param3:Function) : void
      {
         var _loc5_:String = "league.leagueHandler.addLeagueWarChat";
         var _loc4_:RequestVO = new RequestVO(_loc5_,{
            "type":param2,
            "word":param1
         },null,param3);
         _loc4_.loading = true;
         facade.sendNotification("cmdRequestServer",_loc4_);
      }
      
      public function exitLeagueWarChatRoom() : void
      {
         var _loc2_:String = "league.leagueHandler.exitLeagueWarChatRoom";
         var _loc1_:RequestVO = new RequestVO(_loc2_,{});
         _loc1_.loading = true;
         facade.sendNotification("cmdRequestServer",_loc1_);
      }
      
      public function getLeagueWarCampInfo(param1:Function) : void
      {
         var cb:Function = param1;
         var self:UnionWarManager = this;
         var route:String = "leagueWar.leagueWarHandler.getLeagueWarCampInfo";
         var r:RequestVO = new RequestVO(route,{},null,function(param1:Object):void
         {
            if(param1.code == 200)
            {
               self.campInfo = param1;
               UnionManager.getIns().unionWarVo.setEnemy(param1.leagueWar.enemyInfo);
               cb(param1);
            }
         });
         r.loading = true;
         facade.sendNotification("cmdRequestServer",r);
      }
      
      public function exploreLeagueWar(param1:int, param2:int, param3:Function) : void
      {
         var type:int = param1;
         var copyId:int = param2;
         var cb:Function = param3;
         var self:UnionWarManager = this;
         var route:String = "leagueWar.leagueWarHandler.exploreLeagueWar";
         var r:RequestVO = new RequestVO(route,{
            "type":type,
            "copyId":copyId
         },null,function(param1:Object):void
         {
            if(param1.code == 200)
            {
               param1.dungeonId = copyId;
               self.startFight(param1,0);
            }
         });
         r.loading = true;
         facade.sendNotification("cmdRequestServer",r);
      }
      
      public function endLeagueWarExplore(param1:Boolean, param2:Function) : void
      {
         var win:Boolean = param1;
         var cb:Function = param2;
         var self:UnionWarManager = this;
         var route:String = "leagueWar.leagueWarHandler.endLeagueWarExplore";
         var r:RequestVO = new RequestVO(route,{
            "win":(win ? 1 : 0),
            "bossHp":_levelParam.killMonster
         },null,function(param1:Object):void
         {
            cb && cb(win,param1);
            if(param1.hasOwnProperty("copyNum"))
            {
               UnionManager.getIns().removeCount("export",param1.copyNum);
            }
         });
         r.loading = true;
         facade.sendNotification("cmdRequestServer",r);
      }
      
      public function setLeagueWarBuildInfo(param1:Object, param2:Function) : void
      {
         var param:Object = param1;
         var cb:Function = param2;
         var self:UnionWarManager = this;
         var route:String = "leagueWar.leagueWarHandler.setLeagueWarBuildInfo";
         var r:RequestVO = new RequestVO(route,param,null,function(param1:Object):void
         {
            if(param1.code == 200)
            {
               self.updateResource(param1);
            }
            cb(param1);
         });
         r.loading = true;
         facade.sendNotification("cmdRequestServer",r);
      }
      
      public function getLeagueWarFortInfo(param1:int, param2:Function) : void
      {
         var _loc4_:String = "leagueWar.leagueWarHandler.getLeagueWarFortInfo";
         var _loc3_:RequestVO = new RequestVO(_loc4_,{"fortId":param1},null,param2);
         _loc3_.loading = true;
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      public function delReport(param1:int, param2:Function) : void
      {
         var fortId:int = param1;
         var cb:Function = param2;
         var self:UnionWarManager = this;
         var route:String = "leagueWar.leagueWarHandler.delMaxScoreInFort";
         var r:RequestVO = new RequestVO(route,{"fortId":fortId},null,function(param1:Object):void
         {
            if(param1.code == 200)
            {
               self.updateResource(param1);
            }
            cb(param1);
         });
         r.loading = true;
         facade.sendNotification("cmdRequestServer",r);
      }
      
      public function getReports(param1:int, param2:int, param3:Function) : void
      {
         var _loc5_:String = "leagueWar.leagueWarHandler.getLeagueWarReports";
         var _loc4_:RequestVO = new RequestVO(_loc5_,{
            "sessionId":param1,
            "camp":param2
         },null,param3);
         _loc4_.loading = true;
         facade.sendNotification("cmdRequestServer",_loc4_);
      }
      
      public function getCampRank(param1:int, param2:Function) : void
      {
         var _loc4_:String = "leagueWar.leagueWarHandler.getLeagueWarCampRank";
         var _loc3_:RequestVO = new RequestVO(_loc4_,{"unionWar":param1},null,param2);
         _loc3_.loading = true;
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      public function getUserRank(param1:int, param2:Function) : void
      {
         var _loc4_:String = "leagueWar.leagueWarHandler.getLeagueWarUserRank";
         var _loc3_:RequestVO = new RequestVO(_loc4_,{"unionWar":param1},null,param2);
         _loc3_.loading = true;
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function updateResource(param1:Object) : void
      {
         if(param1.hasOwnProperty("leagueWar"))
         {
            if(param1.leagueWar.hasOwnProperty("resource"))
            {
               this.campInfo.leagueWar.myInfo.resource = param1.leagueWar.resource;
            }
            if(param1.leagueWar.hasOwnProperty("score"))
            {
               this.campInfo.leagueWar.myInfo.score = param1.leagueWar.score;
            }
            EventManager.emit("evt_refreshResourceScore");
         }
      }
      
      public function fightBig(param1:int, param2:Function) : void
      {
         var self:UnionWarManager;
         var route:String;
         var r:RequestVO;
         var fortId:int = param1;
         var cb:Function = param2;
         videoJson = null;
         _isEnding = false;
         this._onCopyAbnormal = false;
         self = this;
         route = "scene.leagueHandler.btlForLeagueWar";
         r = new RequestVO(route,{"fortId":fortId},null,function(param1:Object):void
         {
            if(param1.code == 200)
            {
               EventManager.emit("evt_closeUnionWar");
               self.ismuli = param1.isOnline == 1;
               self._currBattleType = 1;
            }
         });
         r.loading = true;
         facade.sendNotification("cmdRequestServer",r);
      }
      
      public function fightSmall(param1:int, param2:Function) : void
      {
         var fortId:int = param1;
         var cb:Function = param2;
         videoJson = null;
         var self:UnionWarManager = this;
         var route:String = "leagueWar.leagueWarHandler.atkSmallFort";
         var r:RequestVO = new RequestVO(route,{"fortId":fortId},null,function(param1:Object):void
         {
            if(param1.code == 200)
            {
               self._fortId = fortId;
               cb && cb(param1);
               self.startFight(param1,2);
            }
         });
         r.loading = true;
         facade.sendNotification("cmdRequestServer",r);
      }
      
      public function startFight(param1:Object, param2:int) : void
      {
         videoJson = null;
         _isEnding = false;
         this.ismuli = false;
         this._currBattleType = param2;
         EventManager.emit("evt_closeUnionWar");
         var _loc3_:int = int(param1.dungeonId);
         var _loc4_:int = UserModelManager.getIns().getCurretPlayerInfo().pMode;
         CommandModelManager.goToBattle(_loc3_,_loc4_,false,1,null);
      }
      
      public function load(param1:BattleLevelParam) : void
      {
         var _loc4_:Object = null;
         var _loc5_:Array = null;
         var _loc3_:* = null;
         var _loc2_:Object = null;
         this._loaded = false;
         this._levelParam = param1;
         this._levelParam.totalTime = param1.coutDownTime;
         param1.preloadMonsterIds = [];
         if(!param1.otherData)
         {
            param1.otherData = {};
            if(!this.videoJson)
            {
               param1.otherData.enemyCamp = UnionManager.getIns().unionWarVo.enemyCamp;
            }
         }
         if(this._levelParam.Response)
         {
            _loc4_ = this._levelParam.Response.message.monster;
            _loc5_ = [];
            for(var _loc6_:int in _loc4_)
            {
               _loc2_ = _loc4_[_loc6_];
               if(_loc2_)
               {
                  param1.preloadMonsterIds.push(_loc2_.id);
               }
            }
         }
         ApplicationFacade.getInstance().sendNotification("CMD_LOAD_BATTLE_ASSET",param1);
      }
      
      public function loadComplete() : void
      {
         if(_onCopyAbnormal)
         {
            close();
            return;
         }
         _loaded = true;
         SimpleTextLog.getIns().log2("loadComplete","videoJson=" + videoJson,ismuli);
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
      
      private function onSingleFinish(param1:Boolean, param2:Object) : void
      {
         var _loc4_:int = _levelParam.Config.id;
         var _loc3_:LevelResultParam = new LevelResultParam(param1,GameFrame.time,0,0,0,0,_loc4_,LevelResultParam.QUIT,GameFrame.battleModelManager.useMagicWeaponCnt,GameFrame.battleModelManager.killMonsterCnt,GameFrame.battleModelManager.useBossCardCnt,"UnionWarManager");
         _levelParam.isSettle = true;
         if(!_loc3_.data)
         {
            _loc3_.data = param2;
         }
         ApplicationFacade.getInstance().sendNotification("CMD_GAMEOVER",_loc3_);
      }
      
      public function quit(param1:Boolean) : void
      {
         var _loc3_:String = null;
         var _loc2_:Object = null;
         var _loc4_:SocketTeamProxy = null;
         if(videoJson)
         {
            return;
         }
         CommandModelManager.pause();
         if(this._currBattleType == 0)
         {
            this.endLeagueWarExplore(param1,this.onSingleFinish);
         }
         else if(this._currBattleType == 2)
         {
            this.endSmall(param1,this.onSingleFinish);
         }
         else if(this._currBattleType == 1)
         {
            if(ismuli)
            {
               _loc3_ = CopyHandlerURL.get_battleExit();
               _loc2_ = {
                  "battleResult":(!param1 ? 4 : 5),
                  "playerInfo":[],
                  "data":[],
                  "frameNum":QCOnServerFrame.cliCurrFrame,
                  "bossHp":_levelParam.killMonster
               };
               _loc4_ = facade.retrieveProxy("teamLoginSocketProxy") as SocketTeamProxy;
               if(_loc4_)
               {
                  _loc4_.request(_loc3_,_loc2_,removeTeamSocket);
               }
            }
         }
      }
      
      private function endSmall(param1:Boolean, param2:Function) : void
      {
         var win:Boolean = param1;
         var cb:Function = param2;
         var route:String = "leagueWar.leagueWarHandler.endAtkSmallFort";
         var r:RequestVO = new RequestVO(route,{
            "win":win,
            "bossHp":_levelParam.killMonster
         },null,function(param1:Object):void
         {
            cb && cb(win,param1);
            if(param1.hasOwnProperty("copyNum"))
            {
               UnionManager.getIns().removeCount("atk",param1.copyNum);
            }
         });
         r.loading = true;
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",r);
      }
      
      public function end() : void
      {
         var _loc1_:Boolean = false;
         SimpleTextLog.getIns().log2("end ","videoJson=" + videoJson,"_isEnding=" + _isEnding);
         if(videoJson || _isEnding)
         {
            return;
         }
         _isEnding = true;
         SimpleTextLog.getIns().log2("end countdownMode",this._levelParam.countdownMode);
         if(this._levelParam.countdownMode == 5)
         {
            this.quit(true);
         }
         else if(this._levelParam.countdownMode == 4 || this._levelParam.countdownMode == 6)
         {
            _loc1_ = BattleModelManager.getIns().getAllMonsterDead();
            if(_loc1_)
            {
               this.quit(true);
            }
            else
            {
               this.quit(false);
            }
         }
      }
      
      public function onLeagueWarFinish(param1:Object) : void
      {
         SimpleTextLog.getIns().log2("onLeagueWarFinish=",JSON.stringify(param1));
         var _loc2_:Boolean = param1.result == 1;
         onSingleFinish(_loc2_,param1);
         if(param1.hasOwnProperty("copyNum"))
         {
            UnionManager.getIns().removeCount("atk",param1.copyNum);
         }
      }
      
      private function removeTeamSocket(param1:Object) : void
      {
         facade.removeProxy("teamLoginSocketProxy");
      }
      
      public function updateMyInfo(param1:Object) : void
      {
         if(param1.hasOwnProperty("score"))
         {
            this.campInfo.leagueWar.myInfo.score = param1.score;
         }
         if(param1.hasOwnProperty("resource"))
         {
            this.campInfo.leagueWar.myInfo.resource = param1.resource;
         }
         if(param1.hasOwnProperty("copyNum"))
         {
            this.campInfo.leagueWar.myInfo.userInfo.copyNum = param1.copyNum;
         }
         if(param1.hasOwnProperty("active"))
         {
            this.campInfo.leagueWar.myInfo.userInfo.active = param1.active;
         }
      }
      
      public function saveMapViewSate(param1:Matrix) : void
      {
         if(param1)
         {
            _mapMatrix = param1;
         }
      }
      
      public function fightAgain() : void
      {
         if(this.currBattleType == 2)
         {
            fightSmall(this.fortId,function(param1:Object):void
            {
               var _loc2_:GateWayParam = new GateWayParam(4,param1.dungeonId,null,false);
               CommandModelManager.exitBattle(_loc2_);
            });
         }
      }
      
      public function reBuildMonsterBirth(param1:Vector.<ObjectVO>) : void
      {
         var _loc11_:ObjectLayerVO = null;
         var _loc2_:ObjectVO = null;
         var _loc12_:ObjectVO = null;
         var _loc3_:Object = null;
         var _loc6_:int = 0;
         var _loc9_:ObjectVO = null;
         var _loc7_:int = 0;
         _loc11_ = null;
         _loc2_ = null;
         var _loc14_:int = 0;
         var _loc13_:int = 0;
         if(this._levelParam.otherData && this._levelParam.otherData.unionWarBossId)
         {
            _loc11_ = BattleMapBase.Ins.map.getObjectLayerByName("prefabs");
            _loc2_ = BattleMapBase.Ins.map.getObjectVo(_loc11_.objects,"雕像");
            _loc2_.properties.manId = Number(this._levelParam.otherData.unionWarBossId);
         }
         if(!this._levelParam.Response)
         {
            return;
         }
         if(!this._levelParam.Response.message)
         {
            return;
         }
         if(!this._levelParam.Response.message.monster)
         {
            return;
         }
         var _loc4_:Object = this._levelParam.Response.message.monster;
         var _loc5_:Array = [];
         for(var _loc8_:int in _loc4_)
         {
            _loc3_ = _loc4_[_loc8_];
            if(_loc3_)
            {
               _loc6_ = 0;
               while(_loc6_ < param1.length)
               {
                  _loc12_ = param1[_loc6_];
                  if(_loc12_.type == "manCreater")
                  {
                     if(_loc12_.properties.id == _loc8_)
                     {
                        _loc12_.properties.mIds = "" + _loc3_.id;
                        _loc12_.properties.monster = _loc3_;
                        _loc5_.push(_loc8_);
                     }
                  }
                  _loc6_++;
               }
            }
         }
         _loc5_ = _loc5_.sort(16);
         var _loc10_:String = _loc5_.join(";");
         _loc7_ = param1.length - 1;
         while(_loc7_ >= 0)
         {
            _loc12_ = param1[_loc7_];
            if(_loc12_.type == "manCreater")
            {
               if(_loc5_.indexOf(_loc12_.properties.id) < 0)
               {
                  param1.splice(_loc7_,1);
               }
               if(_loc12_.properties.id == _loc5_[_loc5_.length - 1])
               {
                  _loc9_ = _loc12_;
               }
            }
            _loc7_--;
         }
         _loc5_.pop();
         if(_loc9_)
         {
            _loc9_.properties.createAfterPointDeadAll = _loc5_.join(";");
            _loc11_ = BattleMapBase.Ins.map.getObjectLayerByName("prefabs");
            _loc2_ = BattleMapBase.Ins.map.getObjectVo(_loc11_.objects,"雕像");
            _loc2_.properties.manId = Number(_loc9_.properties.mIds);
         }
         _loc14_ = 0;
         while(_loc14_ < _loc5_.length)
         {
            _loc7_ = param1.length - 1;
            while(_loc7_ >= 0)
            {
               _loc12_ = param1[_loc7_];
               if(_loc12_.type == "manCreater" && _loc12_.properties.id == _loc5_[_loc14_ + 1])
               {
                  _loc12_.properties.createAfterPointDeadAll = _loc5_[_loc14_];
               }
               _loc7_--;
            }
            _loc14_++;
         }
         _loc13_ = 0;
         while(_loc13_ < param1.length)
         {
            _loc12_ = param1[_loc13_];
            if(_loc12_.type == "monsterTrigger")
            {
               _loc12_.properties.points = _loc10_;
               _loc12_.properties.points;
            }
            _loc13_++;
         }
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
         if(res.error)
         {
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
         var _loc7_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:Object = null;
         this.videoJson = param1;
         var _loc4_:Boolean = false;
         _loc7_ = 0;
         while(_loc7_ < param1.report.sceneInfo.playerInfo.length)
         {
            _loc5_ = param1.report.sceneInfo.playerInfo[_loc7_];
            if(_loc5_)
            {
               _loc5_.isVideo = true;
            }
            _loc7_++;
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
            "monster":param1.report.bossData,
            "data":{
               "dungeonId":_loc3_,
               "battleType":param1.report.battleType
            },
            "dungeonId":_loc3_
         };
         QCOnServerFrame.BU_Frame = false;
         if(_loc6_.frames && _loc6_.frames.length > 0)
         {
            _loc4_ = true;
            if(param2)
            {
               CGModelManager.isUse = true;
            }
            CommandModelManager.goToBattle(_loc3_,1,true,1,{"message":_loc6_},null,CGModelManager.isUse);
         }
         else
         {
            CreateComponent.createAutoWarnBar("没战斗内容");
         }
         PlayPvpVideoCmd.data = _loc6_;
         PlayPvpVideoCmd.lastFrame = param1.report.frames[param1.report.frames.length - 1].currFrame;
         SimpleTextLog.getIns().log2("\tPlayPvpVideoCmd.lastFrame",PlayPvpVideoCmd.lastFrame);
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
         ApplicationFacade.getInstance().sendNotification("CMD_GAMEOVER",_loc1_);
         _levelParam.isSettle = true;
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

