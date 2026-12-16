package com.wdcgame.engine.model
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.display.IDelete;
   import com.wdcgame.utils.VoBasic;
   import models.vo.UserVO;
   
   public class LevelParam extends VoBasic implements IDelete
   {
      
      private var _reviveNum:int = 0;
      
      private var _isMultiplayer:Boolean;
      
      private var _p2:Boolean;
      
      public var nowScreen:int = 1;
      
      public var Config:LevelConfigVO;
      
      private var _users:Vector.<UserVOBase> = new Vector.<UserVOBase>();
      
      private var _transing_users:Vector.<UserVOBase> = new Vector.<UserVOBase>();
      
      private var _musers:Vector.<UserVOBase> = new Vector.<UserVOBase>();
      
      protected var _masters:Vector.<UserVOBase> = new Vector.<UserVOBase>();
      
      public var isOver:Boolean;
      
      private var _bids:Array;
      
      public var isLoadingAsset:Boolean;
      
      private var _score:Number = 0;
      
      public var totalTime:Number = 0;
      
      private var _time:Number = 0;
      
      private var _scoreAdd:Number = 0;
      
      private var _randomMonsterBirth:Object;
      
      public var isCard:Boolean;
      
      public var isUnionBoss:Boolean = false;
      
      public var isWorldBoss:Boolean = false;
      
      public var isTeam:Boolean;
      
      public var isXingDou:Boolean;
      
      public var unionCharIds:Array;
      
      public var isShowStageClear:Boolean;
      
      public var isWin:Boolean;
      
      public var useMagicWeaponCnt:int = 0;
      
      public var useBossCardCnt:int = 0;
      
      public var killMonsterCnt:int = 0;
      
      public var hitComboMax:int = 0;
      
      public var isReviving:Boolean;
      
      public var hasenterGateWay:Boolean;
      
      public var isOut:Boolean;
      
      public var hasReward:Boolean;
      
      public var clientResult:Object = {};
      
      public var drops:Object;
      
      public var transTotal:int = 0;
      
      private var _hasAddRand:Boolean;
      
      public var monsterData:Object;
      
      private var _canUseBattleIds:Object;
      
      public var otherData:Object;
      
      public var isVideo:Boolean;
      
      public var test1000:Boolean = false;
      
      private var _maxTime:int;
      
      private var _killMonster:Array;
      
      private var _locked:Array;
      
      public function LevelParam(param1:LevelConfigVO, param2:Boolean, param3:Boolean)
      {
         super();
         Config = param1;
         _isMultiplayer = param3;
         _p2 = param2;
         _killMonster = [];
      }
      
      public function get killMonster() : Array
      {
         return _killMonster;
      }
      
      public function reTime() : void
      {
         _time = _maxTime;
      }
      
      public function get hasAddRand() : Boolean
      {
         return _hasAddRand;
      }
      
      public function get randomMonsterBirth() : Object
      {
         return _randomMonsterBirth;
      }
      
      public function get time() : Number
      {
         return _time;
      }
      
      public function get score() : int
      {
         return _score;
      }
      
      public function get bids() : Array
      {
         return _bids;
      }
      
      public function get musers() : Vector.<UserVOBase>
      {
         return _musers;
      }
      
      public function get users() : Vector.<UserVOBase>
      {
         return _users;
      }
      
      public function get masters() : Vector.<UserVOBase>
      {
         return _masters;
      }
      
      public function get transing_users() : Vector.<UserVOBase>
      {
         return _transing_users;
      }
      
      public function get isUnionWar() : Boolean
      {
         return Config.isUnionWar();
      }
      
      public function addUservo(param1:UserVOBase, param2:Boolean, param3:Boolean = false, param4:Boolean = false, param5:Boolean = false) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         if(param5)
         {
            _users.push(param1);
            return;
         }
         if(param1)
         {
            _loc6_ = 0;
            _loc7_ = 0;
            if(param1.isUsingWuShuan)
            {
               param1.xp = 0;
            }
            if(param3)
            {
               _loc6_ = param1.xp;
               if(param1.getWingSkill())
               {
                  _loc7_ = int(param1.getWingSkill().currCd);
               }
            }
            if(param2 == false)
            {
               param1.Init();
            }
            param1.clearMaigcTrigger();
            if(param3)
            {
               param1.xp = _loc6_;
               if(param1.getWingSkill())
               {
                  param1.getWingSkill().currCd = _loc7_;
               }
            }
            param1.TransformingBack();
            _users.push(param1);
            addPet(param1,param2,param3);
         }
         else if(param4)
         {
            _users.push(param1);
         }
      }
      
      public function addTransingMonster(param1:UserVO) : void
      {
         _transing_users.push(param1);
      }
      
      public function removeTransingMonster(param1:UserVO) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _transing_users.length)
         {
            if(_transing_users[_loc2_] == param1)
            {
               _transing_users.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
      }
      
      protected function addPet(param1:UserVOBase, param2:Boolean, param3:Boolean = false) : void
      {
      }
      
      public function addMaster(param1:Object) : void
      {
      }
      
      public function getMinx() : Number
      {
         var _loc1_:ScreenRangeConfigVO = Config.screenStart[nowScreen - 1];
         return _loc1_.x;
      }
      
      public function getMaxx() : Number
      {
         var _loc1_:ScreenRangeConfigVO = Config.screenStart[nowScreen - 1];
         return _loc1_.x + _loc1_.width;
      }
      
      public function getMiny() : Number
      {
         var _loc1_:ScreenRangeConfigVO = Config.screenStart[nowScreen - 1];
         return _loc1_.y;
      }
      
      public function getMaxy() : Number
      {
         var _loc1_:ScreenRangeConfigVO = Config.screenStart[nowScreen - 1];
         return _loc1_.y + _loc1_.height;
      }
      
      public function getCurrScreenRangeConfigVO() : ScreenRangeConfigVO
      {
         return Config.screenStart[nowScreen - 1];
      }
      
      public function getScreenRangeConfigVOByScreenId(param1:int) : ScreenRangeConfigVO
      {
         return Config.screenStart[param1 - 1];
      }
      
      public function get isMultiplayer() : Boolean
      {
         return _isMultiplayer;
      }
      
      public function get isP2() : Boolean
      {
         return _p2;
      }
      
      public function get isP2_doubleProtectPoint() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < users.length)
         {
            if(!users[_loc2_].isNotJoinBattle)
            {
               _loc1_++;
            }
            _loc2_++;
         }
         return _loc1_ == 2;
      }
      
      public function get isPmode2_1Join() : Boolean
      {
         return false;
      }
      
      public function get isPmode2_2Join() : Boolean
      {
         return false;
      }
      
      public function getAllUserReady() : Boolean
      {
         return false;
      }
      
      public function Destroy() : void
      {
         if(_users)
         {
            _users.length = 0;
         }
         if(_masters)
         {
            _masters.length = 0;
         }
         if(_musers)
         {
            _musers.length = 0;
         }
         if(_transing_users)
         {
            _transing_users.length = 0;
         }
      }
      
      public function addMonsterUvo(param1:UserVOBase) : void
      {
         if(param1)
         {
            param1.Init();
            _musers.push(param1);
         }
      }
      
      public function removeMonsterUvo(param1:UserVOBase) : void
      {
         var _loc2_:int = _musers.indexOf(param1);
         if(_loc2_ > -1)
         {
            _killMonster.push(param1.charId);
            _musers.splice(_loc2_,1);
         }
      }
      
      public function get reviveNum() : int
      {
         return _reviveNum;
      }
      
      public function Revive() : void
      {
         _reviveNum = _reviveNum + 1;
      }
      
      public function getCanReviveNum() : int
      {
         if(Config.resurrection == -1)
         {
            return -1;
         }
         if(Config.resurrection == 0)
         {
            return 0;
         }
         return Config.resurrection - reviveNum;
      }
      
      public function SetRandomBIds(param1:Array) : void
      {
         this._bids = param1;
      }
      
      public function addScore(param1:Number) : void
      {
         _score += param1;
         if(_score < 0)
         {
            _score = 0;
         }
      }
      
      public function setMaxTime(param1:int) : void
      {
         _maxTime = param1;
      }
      
      public function addTime(param1:int) : void
      {
         if(this.isCard && this.isWin)
         {
            return;
         }
         _time += param1;
         if(_time < 0)
         {
            _time = 0;
         }
      }
      
      public function addScoreAdd(param1:Number) : void
      {
         _scoreAdd += param1;
      }
      
      public function getScoreAdd() : Number
      {
         return _scoreAdd;
      }
      
      public function addRandomMonsterBirth(param1:int, param2:int) : void
      {
         if(!_randomMonsterBirth)
         {
            _randomMonsterBirth = {};
         }
         if(_randomMonsterBirth.hasOwnProperty(param1) == false)
         {
            _randomMonsterBirth[param1] = [];
         }
         _randomMonsterBirth[param1].push(param2);
         this._hasAddRand = true;
      }
      
      public function addCanUseBattleIds(param1:Number, param2:Boolean) : void
      {
         if(!_canUseBattleIds)
         {
            _canUseBattleIds = {};
         }
         _canUseBattleIds[param1] = param2;
      }
      
      public function getCanUseBattleIds(param1:Number) : Number
      {
         if(!_canUseBattleIds)
         {
            _canUseBattleIds = {};
         }
         return _canUseBattleIds[param1] || -1;
      }
      
      public function hasAssa() : Boolean
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this.users.length)
         {
            if(this.users[_loc1_])
            {
               if(this.users[_loc1_].takeSkills)
               {
                  if(this.users[_loc1_].isMe)
                  {
                     if(this.users[_loc1_].takeSkills[ActionState.SkillPassive])
                     {
                        if(this.users[_loc1_].takeSkills[ActionState.SkillPassive].skid == 1303210 || this.users[_loc1_].takeSkills[ActionState.SkillPassive].skid == 1303010)
                        {
                           return true;
                        }
                     }
                  }
               }
            }
            _loc1_++;
         }
         return false;
      }
      
      public function get countdownMode() : int
      {
         return Config._custom.countdownMode;
      }
      
      public function get isCoutDown() : Boolean
      {
         return Config._custom.countdown > 0;
      }
      
      public function get coutDownTime() : int
      {
         return Config._custom.countdown;
      }
      
      public function get bossBuffIds() : Array
      {
         return Config._custom.bossBuffIds;
      }
      
      public function lockKey(param1:String, param2:Boolean) : void
      {
         var _loc3_:int = 0;
         if(!_locked)
         {
            _locked = [];
         }
         if(param2)
         {
            if(_locked.indexOf(param1) == -1)
            {
               _locked.push(param1);
            }
         }
         else
         {
            _loc3_ = 0;
            while(_loc3_ < _locked.length)
            {
               if(_locked[_loc3_] == param1)
               {
                  _locked.splice(_loc3_,1);
                  break;
               }
               _loc3_++;
            }
         }
      }
      
      public function getLockKey(param1:String) : Boolean
      {
         if(!_locked)
         {
            _locked = [];
         }
         return _locked.indexOf(param1) > -1;
      }
   }
}

