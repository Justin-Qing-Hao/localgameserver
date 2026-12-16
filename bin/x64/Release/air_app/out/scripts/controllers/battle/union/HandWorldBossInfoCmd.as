package controllers.battle.union
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.ManCreateManager;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.model.MonsterBirthVO;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.TimeUtil;
   import com.ywxgame.models.manager.RecordUserManager;
   import com.ywxgame.models.manager.WBManager;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.utils.getTimer;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.vo.LevelResultParam;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import prefabs.scripts.ManEntity;
   import viewers.container.BattleMapBase;
   
   public class HandWorldBossInfoCmd extends SimpleCommand
   {
      
      public static var bossChar:ManEntity;
      
      public static var rank2Datas:Object;
      
      private static var _myrankData:Object;
      
      public static var rebirthTime:Number;
      
      public static var lastTime:int;
      
      public static var CurrRoomId:Object;
      
      public static var rebirth:Boolean;
      
      public static var LastDeadTime:int = -3000000;
      
      public static const RTime:int = 30;
      
      private static var _started:Boolean = false;
      
      public static var pNum:int = 0;
      
      public static var meRankIndex:uint = 0;
      
      public static var _users:Array = [];
      
      public static var BattleResponse:Object = {};
      
      private static var _exitUids:Array = [];
      
      public static var __ResuretionTotalTime:Object = {};
      
      public static var _UserHPMP:Object = {};
      
      public function HandWorldBossInfoCmd()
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
         rebirth = false;
         _users.length = 0;
         rank2Datas = null;
         _exitUids.length = 0;
         BattleResponse = {};
         HandWorldBossInfoCmd.pNum = 0;
      }
      
      private static function wbprobe(tag:String) : void
      {
         try
         {
            new URLLoader().load(new URLRequest("http://127.0.0.1:8000/__zm5sp/W_" + tag));
         }
         catch(e:Error)
         {
         }
      }
      
      public static function goBattle() : void
      {
         wbprobe("GOBATTLE_did" + HandWorldBossInfoCmd.BattleResponse.hasOwnProperty("dungeonId") + "_msg" + HandWorldBossInfoCmd.BattleResponse.hasOwnProperty("message"));
         if(HandWorldBossInfoCmd.BattleResponse.hasOwnProperty("dungeonId") && HandWorldBossInfoCmd.BattleResponse.hasOwnProperty("message"))
         {
            HandWorldBossInfoCmd.CurrRoomId = HandWorldBossInfoCmd.BattleResponse.roomId;
            wbprobe("GOBATTLE_CALL_GTB_did" + HandWorldBossInfoCmd.BattleResponse.dungeonId);
            CommandModelManager.goToBattle(HandWorldBossInfoCmd.BattleResponse.dungeonId,1,false,1,HandWorldBossInfoCmd.BattleResponse);
            wbprobe("GOBATTLE_GTB_RETURN");
         }
      }
      
      public static function getTop20DamageRank(param1:int) : Array
      {
         var _loc5_:Object = null;
         var _loc2_:Array = null;
         var _loc6_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:Array = [];
         if(rank2Datas)
         {
            if(param1 == 0)
            {
               param1 = int(meRankIndex);
            }
            if(param1 == 1)
            {
               _loc2_ = rank2Datas.high;
            }
            else if(param1 == 2)
            {
               _loc2_ = rank2Datas.low;
            }
            if(!_loc2_)
            {
               _loc2_ = [];
            }
            _loc6_ = 0;
            while(_loc6_ < _loc2_.length)
            {
               _loc4_ = _loc2_[_loc6_];
               _loc3_.push({
                  "id":_loc4_.id,
                  "uid":_loc4_.uid,
                  "rank":_loc4_.rank,
                  "name":_loc4_.username + "",
                  "damage":_loc4_.percent,
                  "text":"伤害" + _loc4_.percent + "%"
               });
               _loc6_++;
            }
            if(_myrankData)
            {
               _loc5_ = {
                  "uid":_myrankData.uid,
                  "rank":0,
                  "name":UserModelManager.getIns().getCurretPlayerInfo().name,
                  "damage":_myrankData.percent
               };
               _loc5_.text = "你对BOSS造成" + _myrankData.percent + "%的伤害";
            }
            else
            {
               _loc5_ = {};
               _loc5_.text = "你对BOSS造成0%的伤害";
            }
            if(_loc5_)
            {
               _loc3_.unshift(_loc5_);
            }
            if(_loc3_.length > 11)
            {
               _loc3_.length = 11;
            }
         }
         return _loc3_;
      }
      
      public static function getTotalText() : String
      {
         return "当前" + _users.length + "人参战";
      }
      
      public static function buildResponse(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:Array = null;
         var _loc6_:Object = null;
         wbprobe("BUILDRESP_msg" + (param1 && param1.message ? param1.message.length : -1) + "_did" + (param1 ? param1.dungeonId : "nil"));
         for(var _loc2_:String in param1)
         {
            HandWorldBossInfoCmd.BattleResponse[_loc2_] = param1[_loc2_];
         }
         HandWorldBossInfoCmd.BattleResponse.endTime = int((param1.endTime - param1.serverTime) / 1000);
         HandWorldBossInfoCmd.BattleResponse.lastTime = int(getTimer() / 1000);
         _loc3_ = HandWorldBossInfoCmd.BattleResponse.message;
         if(_loc3_ is Array)
         {
            _loc5_ = [];
            for each(_loc4_ in _loc3_ as Array)
            {
               if(_loc4_)
               {
                  _loc6_ = UserModelManager.getIns().playerUserVo1;
                  _loc5_.push({
                     "uid":_loc4_.uid,
                     "name":_loc4_.name || (_loc6_ ? _loc6_.name : ""),
                     "userdata":_loc6_
                  });
               }
            }
            HandWorldBossInfoCmd.BattleResponse.message = {"playerInfos":_loc5_};
            wbprobe("BUILDRESP_NORMALIZED_pi" + _loc5_.length + "_ud" + (UserModelManager.getIns().playerUserVo1 ? 1 : 0));
         }
         wbprobe("BUILDRESP_PRE_GOBATTLE");
         HandWorldBossInfoCmd.goBattle();
      }
      
      public static function getCountDownTime() : int
      {
         var _loc1_:int = 0;
         _loc1_ = HandWorldBossInfoCmd.BattleResponse.endTime - (int(getTimer() / 1000) - HandWorldBossInfoCmd.BattleResponse.lastTime);
         if(_loc1_ < 0)
         {
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      public static function getCountDownOpenTime() : int
      {
         var _loc1_:int = 0;
         _loc1_ = (HandWorldBossInfoCmd.rebirthTime - HandWorldBossInfoCmd.BattleResponse.serverTime) / 1000;
         _loc1_ -= int(getTimer() / 1000) - HandWorldBossInfoCmd.BattleResponse.lastTime;
         if(_loc1_ < 0)
         {
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      public static function getTotalDamage() : String
      {
         var _loc4_:* = null;
         var _loc1_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:String = "";
         if(rank2Datas)
         {
            if(meRankIndex == 1)
            {
               _loc1_ = rank2Datas.high;
            }
            else if(meRankIndex == 2)
            {
               _loc1_ = rank2Datas.low;
            }
            _loc5_ = 0;
            while(_loc5_ < _loc1_.length)
            {
               _loc3_ = _loc1_[_loc5_];
               if(_loc3_.uid == UserModelManager.getIns().getCurretPlayerInfo().uid)
               {
                  if(_loc3_.hasOwnProperty("hit") == false)
                  {
                     _loc3_.hit = 0;
                  }
                  _loc2_ = "你对BOSS造成" + Math.round(_loc3_.hit) + "点伤害";
                  break;
               }
               _loc5_++;
            }
         }
         return _loc2_;
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:String;
         var _locWBSmax_:Number;
         var _locWBSratio_:Number;
         var _locGiveWB:Array;
         var _loc9_:int = 0;
         var _loc15_:Object = null;
         var _loc20_:int = 0;
         var _loc3_:Object = null;
         var _loc21_:int = 0;
         var _loc11_:int = 0;
         var _loc6_:MonsterBirthVO = null;
         var _loc19_:Number = Number(NaN);
         var _loc14_:int = 0;
         var _loc12_:int = 0;
         var _loc2_:LevelResultParam = null;
         var _loc5_:String = null;
         var _loc10_:String = null;
         var _loc16_:Array = null;
         var _loc18_:Array = null;
         var _loc17_:Array = null;
         var _loc8_:int = 0;
         var _loc7_:Number = Number(NaN);
         _loc17_ = null;
         _loc16_ = null;
         _loc18_ = null;
         _loc17_ = null;
         _loc8_ = 0;
         var _loc13_:Object = param1.getBody();
         SimpleTextLog.getIns().log2(this,_loc13_.type,JSON.stringify(_loc13_));
         if(!HandWorldBossInfoCmd.BattleResponse)
         {
            return;
         }
         if(HandWorldBossInfoCmd.CurrRoomId && _loc13_ && _loc13_.hasOwnProperty("roomId"))
         {
            if(HandWorldBossInfoCmd.CurrRoomId != _loc13_ && _loc13_.roomId)
            {
               return;
            }
         }
         super.execute(param1);
         if(_loc13_.type == "onJoinWorldBossCopy")
         {
            wbprobe("PUSH_JOIN_msglen" + (_loc13_.message ? _loc13_.message.length : -1));
            if(_loc13_.message && _loc13_.message.length > 0)
            {
               _loc9_ = 0;
               while(_loc9_ < _loc13_.message.length)
               {
                  _loc15_ = _loc13_.message[_loc9_];
                  if(_loc15_)
                  {
                     _users.push(_loc15_);
                     wbprobe("PUSH_JOIN_uid" + _loc15_.uid + "_myuid" + UserModelManager.getIns().getCurretPlayerInfo().uid + "_hasud" + (_loc15_.hasOwnProperty("userdata") ? 1 : 0));
                     SimpleTextLog.getIns().log2("ud.uid=" + _loc15_.uid);
                     if(_loc15_.uid == UserModelManager.getIns().getCurretPlayerInfo().uid)
                     {
                        if(!_loc15_.hasOwnProperty("userdata") || !_loc15_.userdata)
                        {
                           _loc15_.userdata = UserModelManager.getIns().playerUserVo1;
                        }
                        if(!_loc15_.name)
                        {
                           _loc15_.name = UserModelManager.getIns().getCurretPlayerInfo().name;
                        }
                        HandWorldBossInfoCmd.BattleResponse.message = {"playerInfos":[_loc15_]};
                        wbprobe("PUSH_JOIN_MATCH_GOBATTLE");
                        goBattle();
                     }
                     _loc20_ = _exitUids.indexOf(_loc15_.uid);
                     if(_loc20_ > -1)
                     {
                        _exitUids.splice(_loc20_,1);
                     }
                     if(BattleMapBase.Ins && BattleMapBase.Ins.levInfo.isWorldBoss())
                     {
                        BattleMapBase.Ins.onUnionBossPlayerAdd(_users);
                     }
                  }
                  _loc9_++;
               }
            }
         }
         else if(_loc13_.type == "onExitWorldBossCopy")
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
            if(BattleMapBase.Ins && BattleMapBase.Ins.levInfo.isWorldBoss())
            {
               _loc11_ = 0;
               while(_loc11_ < _exitUids.length)
               {
                  BattleMapBase.Ins.onUnionBossPlayerEixt(_exitUids[_loc11_]);
                  _loc11_++;
               }
            }
         }
         else if(_loc13_.type == "onWorldBossHpChange")
         {
            if(!HandWorldBossInfoCmd.BattleResponse.hasOwnProperty("Boss"))
            {
               HandWorldBossInfoCmd.BattleResponse.Boss = {};
            }
            for(_loc4_ in _loc13_.message)
            {
               HandWorldBossInfoCmd.BattleResponse.Boss[_loc4_] = _loc13_.message[_loc4_];
            }
            if(_loc13_.message.hasOwnProperty("rebirthTime"))
            {
               HandWorldBossInfoCmd.rebirthTime = _loc13_.message.rebirthTime;
            }
            if(_loc13_.message.hasOwnProperty("endTime") && _loc13_.message.hasOwnProperty("serverTime"))
            {
               HandWorldBossInfoCmd.BattleResponse.endTime = int((_loc13_.message.endTime - _loc13_.message.serverTime) / 1000);
               HandWorldBossInfoCmd.BattleResponse.lastTime = int(getTimer() / 1000);
            }
            SimpleTextLog.getIns().log2("BattleResponse.Boss.hp=" + HandWorldBossInfoCmd.BattleResponse.Boss.hp,"bossChar=" + bossChar);
            if(bossChar)
            {
               SimpleTextLog.getIns().log2("BattleResponse.Boss.hp=" + HandWorldBossInfoCmd.BattleResponse.Boss.hp,"bossChar.isdie=" + bossChar.isDie,bossChar.deleted);
               if(bossChar.deleted && Number(HandWorldBossInfoCmd.BattleResponse.Boss.hp) > 0 && !HandWorldBossInfoCmd.rebirth)
               {
                  try
                  {
                     _loc6_ = bossChar.gameObject.monsterBirthVo;
                     if(_loc6_)
                     {
                        _loc6_.mArr = [bossChar.manConfig.id];
                        _loc6_.total = 1;
                        ManCreateManager.getIns().CreateMonsterByBirth(_loc6_,true);
                        HandWorldBossInfoCmd.rebirth = true;
                     }
                  }
                  catch(error:Error)
                  {
                  }
               }
            }
            if(bossChar)
            {
               _loc19_ = Number(HandWorldBossInfoCmd.BattleResponse.Boss.hp);
               _locWBSmax_ = Math.max(1,Number(HandWorldBossInfoCmd.BattleResponse.Boss.hpMax));
               _locWBSratio_ = Math.max(0,Math.min(1,_loc19_ / _locWBSmax_));
               bossChar.userVo.SetHp(_locWBSratio_ * bossChar.userVo.allhpMax);
            }
            BattleMapBase.Ins && BattleMapBase.Ins.onWorldBossChangeHp(HandWorldBossInfoCmd.BattleResponse.Boss.hp);
         }
         else if(_loc13_.type == "onFinishWorldBossCopy")
         {
            SimpleTextLog.getIns().log2("onFinishWorldBossCopy",JSON.stringify(_loc13_));
            if(_loc13_.message.success)
            {
               WBManager.getIns().initData(_loc13_.message);
               if(bossChar)
               {
                  bossChar.userVo.SetHp(0);
               }
               _loc13_.message.costTime;
               _loc14_ = _loc13_.message.costTime / 1000;
               _loc12_ = GameFrame.battleModelManager.hitComboMax;
               _loc2_ = new LevelResultParam(true,-1,_loc12_,1,1,1,GameFrame.battleModelManager.levelInfo.Config.id,-1,GameFrame.battleModelManager.useMagicWeaponCnt,GameFrame.battleModelManager.killMonsterCnt,GameFrame.battleModelManager.useBossCardCnt,"onFinishWorldBossCopy");
               _loc5_ = TimeUtil.FormSecondToMS(_loc14_);
               _loc2_.worldBoss = {};
               _loc10_ = _loc13_.message.finallyKillName;
               _loc2_.worldBoss.txtIntro = _loc10_ + " 给予" + ManModelManager.getIns().getManById(_loc13_.message.bossId).name + "最后一击。挑战用时" + _loc5_;
               _loc2_.worldBoss.rewards = [];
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
                  _loc7_ = Math.floor(_loc13_.message.hit / _loc13_.message.hpMax * 10000) / 10000 * 100;
                  _loc7_ = MathUtils.decimal(_loc7_,2);
                  _loc2_.worldBoss.rewards.push({
                     "type":1,
                     "text":"你一共造成" + _loc7_ + "%伤害，获得以下奖励:",
                     "props":_loc17_
                  });
               }
               if(_loc13_.message.rankReward)
               {
                  _loc17_ = [];
                  _loc16_ = _loc13_.message.rankReward.count.split(";");
                  _loc18_ = _loc13_.message.rankReward.subType.split(",");
                  _loc17_ = [];
                  _loc8_ = 0;
                  while(_loc8_ < _loc16_.length)
                  {
                     _loc17_.push({
                        "count":_loc16_[_loc8_],
                        "subType":_loc18_[_loc8_],
                        "type":_loc13_.message.rankReward.type
                     });
                     _loc8_++;
                  }
                  _loc2_.worldBoss.rewards.push({
                     "type":2,
                     "text":"你的伤害排名第" + _loc13_.message.rank + "，获得以下奖励：",
                     "props":[_loc13_.message.rankReward]
                  });
               }
               if(_loc13_.message.defeatReward)
               {
                  _loc2_.worldBoss.rewards.push({
                     "type":3,
                     "text":"击败",
                     "props":[_loc13_.message.defeatReward]
                  });
               }
               try
               {
                  _locGiveWB = _loc13_.message.defeatReward as Array;
                  if(_locGiveWB && _locGiveWB.length > 0)
                  {
                     facade.sendNotification("CMD_GIVE_ITEM",{"give":_locGiveWB});
                     facade.sendNotification("UPDATE_ITEM");
                  }
                  else if(_loc13_.message.joinReward)
                  {
                     facade.sendNotification("CMD_GIVE_ITEM",{"give":[_loc13_.message.joinReward]});
                     facade.sendNotification("UPDATE_ITEM");
                  }
               }
               catch(errWB:Error)
               {
               }
               _loc2_.worldBoss;
               facade.sendNotification("cmdMissionComplete",_loc2_);
            }
            else if(GameFrame.battleModelManager.levelInfo)
            {
               CommandModelManager.missionCompleteFail("handworldboss");
            }
         }
         else if(_loc13_.type == "onWorldBossCopyKillRank")
         {
            _loc13_;
            rank2Datas = _loc13_.message;
            meRankIndex = rank2Datas.type;
         }
         else if(_loc13_.type == "onWorldBossSelfHit")
         {
            _myrankData = _loc13_.message;
         }
      }
      
      private function gotodie() : void
      {
         CommandModelManager.missionCompleteFail("handworldboss gotodie");
      }
   }
}

