package controllers.battle.union
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.TimeUtil;
   import com.ywxgame.models.manager.RecordUserManager;
   import flash.utils.getTimer;
   import models.GameData;
   import models.managers.CommandModelManager;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.vo.GateWayParam;
   import models.vo.LevelResultParam;
   import models.vo.RequestVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import prefabs.scripts.ManEntity;
   import viewers.container.BattleMapBase;
   
   public class HandUnionBossInfoCmd extends SimpleCommand
   {
      
      public static var bossChar:ManEntity;
      
      public static var rankDatas:Array;
      
      private static var _myrankData:Object;
      
      public static var LastDeadTime:int = -3000000;
      
      public static const RTime:int = 30;
      
      public static var startTime:int;
      
      public static var lastTime:int;
      
      private static var _started:Boolean = false;
      
      public static var pNum:int = 0;
      
      public static var _users:Array = [];
      
      public static var BattleResponse:Object = {};
      
      private static var _exitUids:Array = [];
      
      public static var __ResuretionTotalTime:Object = {};
      
      public static var _UserHPMP:Object = {};
      
      public function HandUnionBossInfoCmd()
      {
         super();
      }
      
      public static function get ResuretionTotalTime() : Number
      {
         var _loc1_:String = UserModelManager.getIns().getCurretPlayerInfo().uid + "_" + RecordUserManager.getIns().currentRecordVo._id;
         if(__ResuretionTotalTime.hasOwnProperty(_loc1_) == false)
         {
            __ResuretionTotalTime[_loc1_] = 30;
         }
         return __ResuretionTotalTime[_loc1_];
      }
      
      public static function SetResuretionTotalTime(param1:int) : void
      {
         var _loc2_:String = UserModelManager.getIns().getCurretPlayerInfo().uid + "_" + RecordUserManager.getIns().currentRecordVo._id;
         __ResuretionTotalTime[_loc2_] = param1;
      }
      
      public static function get UserHPMP() : Object
      {
         var _loc1_:String = UserModelManager.getIns().getCurretPlayerInfo().uid + "_" + RecordUserManager.getIns().currentRecordVo._id;
         return _UserHPMP[_loc1_];
      }
      
      public static function setUserHPMP(param1:Number, param2:Number) : void
      {
         var _loc3_:String = UserModelManager.getIns().getCurretPlayerInfo().uid + "_" + RecordUserManager.getIns().currentRecordVo._id;
         if(_UserHPMP.hasOwnProperty(_loc3_) == false)
         {
            _UserHPMP[_loc3_] = {};
         }
         _UserHPMP[_loc3_]["hp"] = param1;
         _UserHPMP[_loc3_]["mp"] = param2;
      }
      
      public static function Clear() : void
      {
         bossChar = null;
         _users.length = 0;
         rankDatas = null;
         _exitUids.length = 0;
         BattleResponse = {};
         HandUnionBossInfoCmd.pNum = 0;
      }
      
      public static function advanceTime(param1:Number) : void
      {
      }
      
      public static function goBattle() : void
      {
         if(HandUnionBossInfoCmd.BattleResponse.hasOwnProperty("dungeonId") && HandUnionBossInfoCmd.BattleResponse.hasOwnProperty("message"))
         {
            CommandModelManager.goToBattle(HandUnionBossInfoCmd.BattleResponse.dungeonId,1,false,1,HandUnionBossInfoCmd.BattleResponse);
         }
      }
      
      public static function getTop20DamageRank() : Array
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:Array = [];
         if(rankDatas)
         {
            _loc4_ = 0;
            while(_loc4_ < rankDatas.length)
            {
               _loc2_ = rankDatas[_loc4_];
               _loc1_.push({
                  "uid":_loc2_.uid,
                  "rank":_loc2_.randk,
                  "name":_loc2_.username + "",
                  "damage":_loc2_.percent,
                  "text":"伤害" + _loc2_.percent + "%"
               });
               _loc4_++;
            }
            if(_myrankData)
            {
               _loc3_ = {
                  "uid":_myrankData.uid,
                  "rank":0,
                  "name":UserModelManager.getIns().getCurretPlayerInfo().name,
                  "damage":_myrankData.percent
               };
               _loc3_.text = "你对BOSS造成" + _myrankData.percent + "%的伤害";
            }
            else
            {
               _loc3_ = {};
               _loc3_.text = "你对BOSS造成0%的伤害";
            }
            if(rankDatas.length > 0 && _loc3_)
            {
               _loc1_.unshift(_loc3_);
            }
            if(_loc1_.length > 11)
            {
               _loc1_.length = 11;
            }
         }
         return _loc1_;
      }
      
      public static function getTotalText() : String
      {
         return "当前" + _users.length + "人参战";
      }
      
      public static function buildResponse(param1:Object) : void
      {
         for(var _loc2_:String in param1)
         {
            HandUnionBossInfoCmd.BattleResponse[_loc2_] = param1[_loc2_];
         }
         HandUnionBossInfoCmd.BattleResponse.startTime = int((param1.startTime - param1.serverTime) / 1000);
         HandUnionBossInfoCmd.BattleResponse.serverStartTime = param1.startTime;
         GameData.serverTime = param1.serverTime;
         HandUnionBossInfoCmd.BattleResponse.endTime = int((param1.endTime - param1.serverTime) / 1000);
         HandUnionBossInfoCmd.BattleResponse.lastTime = int(getTimer() / 1000);
         HandUnionBossInfoCmd.goBattle();
      }
      
      public static function getCountDownTime() : int
      {
         var _loc1_:int = 0;
         _loc1_ = HandUnionBossInfoCmd.BattleResponse.endTime - (int(getTimer() / 1000) - HandUnionBossInfoCmd.BattleResponse.lastTime);
         if(_loc1_ < 0)
         {
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      public static function getCountDownOpenTime(param1:Boolean = false) : int
      {
         var _loc2_:int = 0;
         if(HandUnionBossInfoCmd.BattleResponse.serverStartTime > 0 && GameData.serverTime >= HandUnionBossInfoCmd.BattleResponse.serverStartTime)
         {
            _loc2_ = 0;
         }
         else
         {
            _loc2_ = HandUnionBossInfoCmd.BattleResponse.startTime - (int(getTimer() / 1000) - HandUnionBossInfoCmd.BattleResponse.lastTime);
            if(_loc2_ <= 0)
            {
               if(GameData.serverTime < HandUnionBossInfoCmd.BattleResponse.serverStartTime)
               {
                  DateModelManager.getIns().requestTime(backTimeHandler);
               }
               return (HandUnionBossInfoCmd.BattleResponse.serverStartTime - GameData.serverTime) / 1000;
            }
         }
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         return _loc2_;
      }
      
      private static function backTimeHandler(param1:Number) : void
      {
      }
      
      public static function getTotalDamage() : String
      {
         var _loc3_:* = null;
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:String = "";
         if(rankDatas)
         {
            _loc4_ = 0;
            while(_loc4_ < rankDatas.length)
            {
               _loc2_ = rankDatas[_loc4_];
               if(_loc2_.uid == UserModelManager.getIns().getCurretPlayerInfo().uid)
               {
                  if(_loc2_.hasOwnProperty("hit") == false)
                  {
                     _loc2_.hit = 0;
                  }
                  _loc1_ = "你对BOSS造成" + Math.round(_loc2_.hit) + "点伤害";
                  break;
               }
               _loc4_++;
            }
         }
         return _loc1_;
      }
      
      public static function StartFight() : void
      {
         if(_started)
         {
            return;
         }
         _started = true;
         var _loc1_:RequestVO = new RequestVO("league.leagueHandler.challengeBoss",{"pNum":HandUnionBossInfoCmd.pNum},HandUnionBossInfoCmd.onServerBack);
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc1_);
         HandUnionBossInfoCmd.Clear();
      }
      
      private static function onServerBack(param1:Object) : void
      {
         var _loc2_:GateWayParam = new GateWayParam(3,-1,null,true);
         CommandModelManager.exitBattle(_loc2_);
         HandUnionBossInfoCmd.buildResponse(param1);
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:Array = null;
         var _loc9_:int = 0;
         var _loc15_:Object = null;
         var _loc20_:int = 0;
         var _loc3_:Object = null;
         var _loc21_:int = 0;
         var _loc11_:int = 0;
         var _loc19_:Number = NaN;
         var _loc14_:int = 0;
         var _loc12_:int = 0;
         var _loc2_:LevelResultParam = null;
         var _loc6_:String = null;
         var _loc10_:String = null;
         var _loc16_:Array = null;
         var _loc18_:Array = null;
         var _loc17_:Array = null;
         var _loc8_:int = 0;
         var _loc7_:Number = NaN;
         var _loc13_:Object = param1.getBody();
         SimpleTextLog.getIns().log2(_loc13_.type);
         if(!HandUnionBossInfoCmd.BattleResponse)
         {
            return;
         }
         super.execute(param1);
         if(_loc13_.type == "onJoinLeagueBossCopy")
         {
            if(_loc13_.message && _loc13_.message.length > 0)
            {
               _loc4_ = [];
               _loc9_ = 0;
               while(_loc9_ < _loc13_.message.length)
               {
                  _loc15_ = _loc13_.message[_loc9_];
                  if(_loc15_)
                  {
                     _users.push(_loc15_);
                     _loc4_.push(_loc15_);
                     if(_loc15_.uid == UserModelManager.getIns().getCurretPlayerInfo().uid)
                     {
                        HandUnionBossInfoCmd.BattleResponse.message = {"playerInfos":[_loc15_]};
                        goBattle();
                     }
                     _loc20_ = _exitUids.indexOf(_loc15_.uid);
                     if(_loc20_ > -1)
                     {
                        _exitUids.splice(_loc20_,1);
                     }
                  }
                  _loc9_++;
               }
               if(BattleMapBase.Ins && BattleMapBase.Ins.levInfo.isUnionBoss())
               {
                  BattleMapBase.Ins.onUnionBossPlayerAdd(_loc4_);
               }
            }
         }
         else if(_loc13_.type == "onExitLeagueBossCopy")
         {
            _exitUids.push(_loc13_.message.uid);
            _loc21_ = 0;
            while(_loc21_ < _users.length)
            {
               _loc3_ = _users[_loc21_];
               if(_loc3_ && _loc3_.uid == _loc13_.message.uid)
               {
                  _users.splice(_loc21_,1);
                  break;
               }
               _loc21_++;
            }
            _loc13_;
            if(BattleMapBase.Ins && BattleMapBase.Ins.levInfo.isUnionBoss())
            {
               _loc11_ = 0;
               while(_loc11_ < _exitUids.length)
               {
                  BattleMapBase.Ins.onUnionBossPlayerEixt(_exitUids[_loc11_]);
                  _loc11_++;
               }
            }
         }
         else if(_loc13_.type == "onLeagueBossHpChange")
         {
            if(!HandUnionBossInfoCmd.BattleResponse.hasOwnProperty("Boss"))
            {
               HandUnionBossInfoCmd.BattleResponse.Boss = {};
            }
            for(var _loc5_:String in _loc13_.message)
            {
               HandUnionBossInfoCmd.BattleResponse.Boss[_loc5_] = _loc13_.message[_loc5_];
            }
            HandUnionBossInfoCmd.BattleResponse.Boss;
            if(bossChar)
            {
               _loc19_ = Number(HandUnionBossInfoCmd.BattleResponse.Boss.hp);
               bossChar.userVo.SetHp(_loc19_);
            }
         }
         else if(_loc13_.type == "onFinishLeagueBossCopy")
         {
            if(_loc13_.message.success)
            {
               if(bossChar)
               {
                  bossChar.userVo.SetHp(0);
               }
               _loc13_.message.costTime;
               _loc14_ = _loc13_.message.costTime / 1000;
               _loc12_ = GameFrame.battleModelManager.hitComboMax;
               _loc2_ = new LevelResultParam(true,-1,_loc12_,1,1,1,GameFrame.battleModelManager.levelInfo.Config.id,-1,GameFrame.battleModelManager.useMagicWeaponCnt,GameFrame.battleModelManager.killMonsterCnt,GameFrame.battleModelManager.useBossCardCnt,"onFinishLeagueBossCopy");
               _loc6_ = TimeUtil.FormSecondToMS(_loc14_);
               _loc2_.unionBoss = {};
               _loc10_ = _loc13_.message.finallyKillName;
               _loc2_.unionBoss.txtIntro = _loc10_ + " 给予" + ManModelManager.getIns().getManById(_loc13_.message.bossId).name + "最后一击。挑战用时" + _loc6_;
               _loc2_.unionBoss.rewards = [];
               if(_loc13_.message.joinReward)
               {
                  _loc16_ = _loc13_.message.joinReward.count.split(",");
                  _loc18_ = _loc13_.message.joinReward.subType.split(",");
                  _loc17_ = [];
                  _loc8_ = 0;
                  while(_loc8_ < _loc16_.length)
                  {
                     _loc17_.push({
                        "count":_loc16_[_loc8_],
                        "subType":_loc18_[_loc8_],
                        "type":_loc13_.message.joinReward.type
                     });
                     _loc8_++;
                  }
                  _loc7_ = Math.floor(_loc13_.message.hit * 10000 / _loc13_.message.hpMax) / 100;
                  _loc7_ = MathUtils.decimal(_loc7_,2);
                  _loc2_.unionBoss.rewards.push({
                     "type":1,
                     "text":"你一共造成" + _loc7_ + "%伤害，获得以下奖励:",
                     "props":_loc17_
                  });
               }
               if(_loc13_.message.rankReward)
               {
                  _loc2_.unionBoss.rewards.push({
                     "type":2,
                     "text":"你的伤害排名第" + _loc13_.message.rank + "，获得以下奖励：",
                     "props":[_loc13_.message.rankReward]
                  });
               }
               if(_loc13_.message.defeatReward)
               {
                  _loc2_.unionBoss.rewards.push({
                     "type":3,
                     "text":"击败",
                     "props":[_loc13_.message.defeatReward]
                  });
               }
               _loc2_.unionBoss;
               facade.sendNotification("cmdMissionComplete",_loc2_);
            }
            else if(GameFrame.battleModelManager.levelInfo)
            {
               CommandModelManager.missionCompleteFail("handunionboss");
            }
         }
         else if(_loc13_.type == "onBossCopyKillRank")
         {
            _loc13_;
            rankDatas = _loc13_.message;
         }
         else if(_loc13_.type == "onBossCopySelfHit")
         {
            _myrankData = _loc13_.message;
         }
      }
      
      private function gotodie() : void
      {
         CommandModelManager.missionCompleteFail("handunionboss gotodie");
      }
   }
}

