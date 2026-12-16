package com.wdcgame.engine.managers
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.IEntity;
   import com.wdcgame.engine.model.DamageInfoParam;
   import com.wdcgame.engine.model.HatredVO;
   import com.wdcgame.engine.model.LevelParam;
   import com.wdcgame.engine.model.ResurrectionPoint;
   import com.wdcgame.engine.model.ScreenRangeConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.Vector2D;
   import flash.display.Shape;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   import models.GameData;
   import models.vo.UserVO;
   import prefabs.scripts.ManEntity;
   import viewers.component.HurtEffect;
   
   public class BattleModelManagerBase implements IAnimatable
   {
      
      public static const BAO_JI_RATIO:Number = 0.75;
      
      public static const DODGE_RATIO:Number = 0.75;
      
      public var screenTotal:int;
      
      protected var _levelInfo:LevelParam;
      
      public var countDownTime:int;
      
      private var _hitCombo:int = 0;
      
      private var _hitComboMax:int = 0;
      
      private var _hpToXPArr:Array;
      
      private var _dropItems:Array = [];
      
      public var copyLevel:int;
      
      private var _battleSelectID:int = -1;
      
      private var _monsterEntityIds:Array = [];
      
      public var nowPlayer:UserVOBase;
      
      protected var _entitys:Vector.<GameObject> = new Vector.<GameObject>();
      
      private var _nowScreen:int = 0;
      
      private var _attackedTotalNum:Object = {};
      
      private var _attackedTime:Object = {};
      
      public var isEscape:Boolean = false;
      
      private var _ID:int = 0;
      
      public var MonsterAI:Boolean = true;
      
      private var _randomSeed:Number = 1000;
      
      private var _screenMonsterTrigger:Dictionary = new Dictionary();
      
      private var _secTime:Number = 0;
      
      private var _enterCopyResponse:Object;
      
      private var _finishCopy:Object;
      
      private var _deletedItems:Object;
      
      private var _lastHitTime:int = 0;
      
      private var _startTime:int;
      
      public var stagePort:Rectangle;
      
      public var viewPort:Rectangle;
      
      private var _dropObjects:Object = {};
      
      private var _hurtMan:Object = {};
      
      private var _killMonsters:Array;
      
      private var __test:Object;
      
      private var ss:Shape;
      
      private var _camp1:Vector.<GameObject> = new Vector.<GameObject>();
      
      private var _camp2:Vector.<GameObject> = new Vector.<GameObject>();
      
      private var _camp1Att:Vector.<IEntity> = new Vector.<IEntity>();
      
      private var _camp2Att:Vector.<IEntity> = new Vector.<IEntity>();
      
      private var _toDieVec:Vector.<IEntity> = new Vector.<IEntity>();
      
      private var p2ran:Rectangle = new Rectangle();
      
      private var rec12:Rectangle;
      
      public var IsBitmapHit:Boolean = false;
      
      private var _monsterTotal:int = 0;
      
      private var _currentMonsterTotal:int = 0;
      
      private var _currentMonsterDead:Object;
      
      private var _hatredDict:Dictionary = new Dictionary();
      
      private var _screenMonsterTotalDict:Object = {};
      
      protected var _attackInfos:Array = [];
      
      public var DropByServer:Boolean;
      
      public var tipSkill:Object = {};
      
      private var _currentMonsterDeadArr:Array;
      
      private var _rand:Number = 0;
      
      public function BattleModelManagerBase()
      {
         super();
         init();
      }
      
      public function get hitComboMax() : int
      {
         var _loc2_:int = 0;
         var _loc1_:UserVO = null;
         if(this._levelInfo)
         {
            _loc2_ = 0;
            while(_loc2_ < this._levelInfo.users.length)
            {
               _loc1_ = UserVO(this._levelInfo.users[_loc2_]);
               if(_loc1_ && _loc1_.userId == GameData.uid)
               {
                  this._levelInfo.hitComboMax = Math.max(this._levelInfo.hitComboMax,_loc1_.hitComboMax);
               }
               _loc2_++;
            }
            return this._levelInfo.hitComboMax;
         }
         return _hitComboMax;
      }
      
      public function get useMagicWeaponCnt() : int
      {
         if(this._levelInfo)
         {
            return this._levelInfo.useMagicWeaponCnt;
         }
         return 0;
      }
      
      public function get killMonsterCnt() : int
      {
         if(this._levelInfo)
         {
            return _levelInfo.killMonsterCnt;
         }
         return 0;
      }
      
      public function get useBossCardCnt() : int
      {
         if(this._levelInfo)
         {
            return _levelInfo.useBossCardCnt;
         }
         return 0;
      }
      
      public function get randomSeed() : Number
      {
         return _randomSeed;
      }
      
      public function set randomSeed(param1:Number) : void
      {
         _randomSeed = param1;
      }
      
      public function get screenMonsterTotalDict() : Object
      {
         return _screenMonsterTotalDict;
      }
      
      public function get entitys() : Vector.<GameObject>
      {
         return _entitys;
      }
      
      public function get currentMonsterDead() : Object
      {
         return _currentMonsterDead;
      }
      
      public function get levelInfo() : LevelParam
      {
         return _levelInfo;
      }
      
      public function setCurrentLevelInfo(param1:LevelParam) : void
      {
         _levelInfo = param1;
      }
      
      public function get dropItems() : Array
      {
         return _dropItems;
      }
      
      public function init() : void
      {
         _nowScreen = 0;
         _hitCombo = 0;
         _hitComboMax = 0;
         _lastHitTime = 0;
         _hpToXPArr = [];
         _screenMonsterTotalDict = {};
         destory();
         _monsterTotal = 0;
         _currentMonsterTotal = 0;
         _secTime = 0;
         _hurtMan = {};
         _killMonsters = [];
         _currentMonsterDead = {};
         _currentMonsterDeadArr = [];
         _attackedTotalNum = {};
         _attackedTime = {};
         for(var _loc1_:String in _hatredDict)
         {
            delete _hatredDict[_loc1_];
         }
         MathUtils.RandSeed = 1000;
         this._rand = 0;
         _attackInfos = [];
         tipSkill = {};
      }
      
      public function getRandom(param1:String, param2:Boolean = true) : Number
      {
         var _loc3_:Number = NaN;
         if(_levelInfo && _levelInfo.isMultiplayer && param2)
         {
            if(GameData.isRelease == false)
            {
            }
            return this._rand;
         }
         if(_levelInfo && _levelInfo.isMultiplayer && !param2)
         {
            createRandom(NaN);
            return this._rand;
         }
         if(_levelInfo && _levelInfo.Config.isPetLeiTai())
         {
            return this._rand;
         }
         if(_levelInfo && _levelInfo.Config.isPetBrawl())
         {
            return this._rand;
         }
         if(_levelInfo && _levelInfo.Config.isPetTower())
         {
            return MathUtils.getRandom(NaN);
         }
         return MathUtils.getRandom(NaN);
      }
      
      public function createRandom(param1:Number) : void
      {
         if(!isNaN(param1))
         {
            this._rand = 0;
         }
         else
         {
            this._rand = MathUtils.getRandom(MathUtils.RandSeed);
         }
      }
      
      public function getRandomDirectX(param1:Boolean) : int
      {
         var _loc2_:Number = getRandom("getRandomDirectX",param1);
         if(_loc2_ < 0.5)
         {
            _loc2_ = -1;
         }
         else
         {
            _loc2_ = 1;
         }
         return _loc2_;
      }
      
      public function getGameTimer() : int
      {
         return getTimer();
      }
      
      public function getSID() : int
      {
         _ID = _ID + 1;
         return _ID;
      }
      
      public function clearSID() : void
      {
         _ID = 0;
      }
      
      public function checkHurtManData() : void
      {
      }
      
      public function addAttackInfo(param1:Object) : void
      {
         _attackInfos.push(param1);
      }
      
      public function addEntity(param1:GameObject, param2:int) : void
      {
         if(_entitys.indexOf(param1) == -1)
         {
            _entitys.push(param1);
         }
         if(param2 == 1)
         {
            if(_camp1.indexOf(param1) == -1)
            {
               _camp1.push(param1);
            }
         }
         else if(param2 == 2)
         {
            if(_camp2.indexOf(param1) == -1)
            {
               _camp2.push(param1);
            }
         }
      }
      
      public function removeEntity(param1:GameObject) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _entitys.length)
         {
            if(_entitys[_loc2_] == param1)
            {
               _entitys.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
         if(param1.tags.indexOf("monster") > -1)
         {
         }
         if(param1.campId == 1)
         {
            removeFromCamp(_camp1,param1);
         }
         else if(param1.campId == 2)
         {
            removeFromCamp(_camp2,param1);
         }
      }
      
      private function removeFromCamp(param1:Vector.<GameObject>, param2:GameObject) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            if(param1[_loc3_] == param2)
            {
               param1.splice(_loc3_,1);
            }
            _loc3_++;
         }
      }
      
      public function removeMonsterByUid(param1:int, param2:int) : void
      {
         if(removeEntityByUid(param1,false))
         {
            if(param2 != -1)
            {
            }
         }
      }
      
      public function removeEntityByUid(param1:int, param2:Boolean) : Boolean
      {
         var _loc3_:* = null;
         return false;
      }
      
      private function removeFromCamp2(param1:Vector.<GameObject>, param2:int) : void
      {
         var _loc3_:GameObject = null;
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = param1[_loc4_] as GameObject;
            if(_loc3_.Id == param2)
            {
               param1.splice(_loc4_,1);
               break;
            }
            _loc4_++;
         }
      }
      
      public function destory() : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _entitys.length)
         {
            if(_entitys[_loc2_])
            {
               _entitys[_loc2_].Destroy();
            }
            _loc2_++;
         }
         _entitys.splice(0,_entitys.length);
         _camp1.length = 0;
         _camp2.length = 0;
         _camp1Att.length = 0;
         _camp2Att.length = 0;
         _toDieVec.length = 0;
         for(var _loc1_:String in _screenMonsterTrigger)
         {
            delete _screenMonsterTrigger[_loc1_];
         }
         _monsterTotal = 0;
      }
      
      public function addScreenMonsterTotalNum(param1:int, param2:int) : void
      {
         if(_screenMonsterTotalDict.hasOwnProperty(param1) == false)
         {
            _screenMonsterTotalDict[param1] = 0;
         }
         var _loc3_:int = param1;
         var _loc4_:Number = _screenMonsterTotalDict[_loc3_] + param2;
         _screenMonsterTotalDict[_loc3_] = _loc4_;
      }
      
      public function addMonsterTotalNum(param1:int) : void
      {
         _monsterTotal += param1;
      }
      
      public function addCurrentMonsterTotalNum(param1:int, param2:int, param3:Boolean = true) : void
      {
         _currentMonsterTotal += param2;
         if(param2 < 0)
         {
            if(this.levelInfo && param3)
            {
               this.levelInfo.killMonsterCnt++;
            }
            if(_currentMonsterDead.hasOwnProperty(param1) == false)
            {
               _currentMonsterDead[param1] = 0;
            }
            var _loc4_:int = param1;
            var _loc5_:Number = _currentMonsterDead[_loc4_] + Math.abs(param2);
            _currentMonsterDead[_loc4_] = _loc5_;
            _currentMonsterDeadArr.push(param1);
         }
      }
      
      public function getMonsterIsDeadById(param1:int) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:int = this._currentMonsterDeadArr.indexOf(param1);
         _loc2_ = _loc3_ > -1;
         if(_loc2_)
         {
            this._currentMonsterDeadArr.splice(_loc3_,1);
         }
         return _loc2_;
      }
      
      public function getMonsterBirthAllDead(param1:int) : Boolean
      {
         return false;
      }
      
      public function getPlayerByEntityId(param1:Number) : GameObject
      {
         var _loc3_:int = 0;
         var _loc2_:GameObject = null;
         _loc3_ = 0;
         while(_loc3_ < _entitys.length)
         {
            _loc2_ = _entitys[_loc3_];
            if(_loc2_.Id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getPlayerByEntityChar(param1:Number) : GameObject
      {
         var _loc3_:int = 0;
         var _loc2_:GameObject = null;
         _loc3_ = 0;
         while(_loc3_ < _entitys.length)
         {
            _loc2_ = _entitys[_loc3_];
            _loc3_++;
         }
         return null;
      }
      
      public function getCamp1() : Vector.<GameObject>
      {
         return _camp1;
      }
      
      public function getCamp2() : Vector.<GameObject>
      {
         return _camp2;
      }
      
      public function getManInNearView(param1:Vector2D, param2:int, param3:Boolean = false, param4:Boolean = false, param5:Array = null, param6:Array = null) : GameObject
      {
         var _loc9_:GameObject = null;
         var _loc8_:GameObject = null;
         var _loc12_:int = 0;
         var _loc11_:ManEntity = null;
         var _loc10_:Number = NaN;
         var _loc7_:Number = 1.7976931348623157e+308;
         _loc12_ = 0;
         while(_loc12_ < this._entitys.length)
         {
            _loc9_ = this._entitys[_loc12_];
            if(!_loc9_.isDie)
            {
               _loc11_ = _loc9_.getComponent(ManEntity) as ManEntity;
               if(_loc11_)
               {
                  if(!(_loc11_ && _loc11_.isHide && !param4))
                  {
                     if(!(_loc11_ && _loc11_.manConfig && _loc11_.manConfig.isHatredZero && !param3))
                     {
                        if(!(param5 && param5.indexOf(_loc9_) != -1))
                        {
                           if(!(param6 && param6.indexOf(_loc11_.manConfig.id) != -1))
                           {
                              if(_loc9_.campId != param2 && _loc9_.tags.indexOf("man") > -1)
                              {
                                 _loc10_ = _loc9_.Position.dist(param1);
                                 if(_loc10_ < _loc7_)
                                 {
                                    _loc7_ = _loc10_;
                                    _loc8_ = _loc9_;
                                 }
                              }
                           }
                        }
                     }
                  }
               }
            }
            _loc12_++;
         }
         return _loc8_;
      }
      
      public function getManInNearViewInScreen(param1:Vector2D, param2:int, param3:Boolean = false, param4:Boolean = false, param5:Array = null, param6:Array = null, param7:Rectangle = null) : GameObject
      {
         var _loc8_:GameObject = null;
         var _loc12_:GameObject = null;
         var _loc10_:int = 0;
         var _loc15_:ManEntity = null;
         var _loc13_:Number = NaN;
         var _loc14_:Point = null;
         var _loc9_:Boolean = false;
         var _loc11_:Number = 1.7976931348623157e+308;
         _loc10_ = 0;
         while(_loc10_ < this._entitys.length)
         {
            _loc8_ = this._entitys[_loc10_];
            if(!_loc8_.isDie)
            {
               _loc15_ = _loc8_.getComponent(ManEntity) as ManEntity;
               if(_loc15_)
               {
                  if(!(_loc15_ && _loc15_.isHide && !param4))
                  {
                     if(!(_loc15_ && _loc15_.manConfig && _loc15_.manConfig.isHatredZero && !param3))
                     {
                        if(!(param5 && param5.indexOf(_loc8_) != -1))
                        {
                           if(!(param6 && param6.indexOf(_loc15_.manConfig.id) != -1))
                           {
                              if(_loc8_.campId != param2 && _loc8_.tags.indexOf("man") > -1)
                              {
                                 _loc13_ = _loc8_.Position.dist(param1);
                                 _loc14_ = _loc8_.localToGlobal(new Point());
                                 _loc9_ = false;
                                 if(param7.height != 0)
                                 {
                                    _loc9_ = param7.contains(_loc14_.x,_loc14_.y);
                                 }
                                 else if(_loc14_.x > param7.x && _loc14_.x < param7.x + param7.width)
                                 {
                                    _loc9_ = true;
                                 }
                                 if(_loc13_ < _loc11_ && _loc9_)
                                 {
                                    _loc11_ = _loc13_;
                                    _loc12_ = _loc8_;
                                 }
                              }
                           }
                        }
                     }
                  }
               }
            }
            _loc10_++;
         }
         return _loc12_;
      }
      
      public function getManNoMeCamp(param1:int, param2:Boolean) : Vector.<GameObject>
      {
         var _loc4_:GameObject = null;
         var _loc7_:int = 0;
         var _loc6_:CharEntity = null;
         var _loc5_:Vector.<GameObject> = new Vector.<GameObject>();
         var _loc3_:Number = 1.7976931348623157e+308;
         _loc7_ = 0;
         while(_loc7_ < this._entitys.length)
         {
            _loc4_ = this._entitys[_loc7_];
            if(!_loc4_.isDie)
            {
               _loc6_ = _loc4_.getComponent(CharEntity) as CharEntity;
               if(_loc6_)
               {
                  if(!(_loc6_ && _loc6_.userVo.charId == 700306))
                  {
                     if(!(_loc6_ && _loc6_.userVo.charId == 71001))
                     {
                        if(!(_loc6_ && _loc6_.isHide && !param2))
                        {
                           if(!(_loc6_ && _loc6_.manConfig && _loc6_.manConfig.isHatredZero))
                           {
                              if(_loc4_.campId != param1 && _loc4_.tags.indexOf("man") > -1)
                              {
                                 _loc5_.push(_loc4_);
                              }
                           }
                        }
                     }
                  }
               }
            }
            _loc7_++;
         }
         return _loc5_;
      }
      
      public function getManNoMeCampCotainFairy(param1:int, param2:Boolean) : Vector.<GameObject>
      {
         var _loc4_:GameObject = null;
         var _loc7_:int = 0;
         var _loc6_:CharEntity = null;
         var _loc5_:Vector.<GameObject> = new Vector.<GameObject>();
         var _loc3_:Number = 1.7976931348623157e+308;
         _loc7_ = 0;
         while(_loc7_ < this._entitys.length)
         {
            _loc4_ = this._entitys[_loc7_];
            if(!_loc4_.isDie)
            {
               _loc6_ = _loc4_.getComponent(CharEntity) as CharEntity;
               if(!(_loc6_ && _loc6_.userVo.charId == 700306))
               {
                  if(!(_loc6_ && _loc6_.userVo.charId == 71001))
                  {
                     if(!(_loc6_ && _loc6_.isHide && !param2))
                     {
                        if(!(_loc6_ && _loc6_.manConfig && _loc6_.manConfig.isHatredZero))
                        {
                           if(_loc4_.campId != param1 && (_loc4_.tags.indexOf("man") > -1 || _loc4_.tags.indexOf("fairy") > -1 || _loc4_.tags.indexOf("magicWeapon") > -1 || _loc4_.tags.indexOf("weaponSpirit") > -1))
                           {
                              _loc5_.push(_loc4_);
                           }
                        }
                     }
                  }
               }
            }
            _loc7_++;
         }
         return _loc5_;
      }
      
      public function getManMeCamp(param1:int) : Vector.<GameObject>
      {
         var _loc3_:GameObject = null;
         var _loc6_:int = 0;
         var _loc5_:CharEntity = null;
         var _loc4_:Vector.<GameObject> = new Vector.<GameObject>();
         var _loc2_:Number = 1.7976931348623157e+308;
         _loc6_ = 0;
         while(_loc6_ < this._entitys.length)
         {
            _loc3_ = this._entitys[_loc6_];
            if(!_loc3_.isDie)
            {
               _loc5_ = _loc3_.getComponent(CharEntity) as CharEntity;
               if(!(_loc5_ && _loc5_.userVo.charId == 700306))
               {
                  if(!(_loc5_ && _loc5_.userVo.charId == 71001))
                  {
                     if(_loc3_.campId == param1 && _loc3_.tags.indexOf("man") > -1)
                     {
                        _loc4_.push(_loc3_);
                     }
                  }
               }
            }
            _loc6_++;
         }
         return _loc4_;
      }
      
      public function getManNoMeCampHatred(param1:GameObject) : Vector.<GameObject>
      {
         var _loc4_:GameObject = null;
         var _loc7_:int = 0;
         var _loc6_:CharEntity = null;
         var _loc2_:int = param1.campId;
         var _loc5_:Vector.<GameObject> = new Vector.<GameObject>();
         var _loc3_:GameObject = this.getHatredEntity(param1);
         if(_loc3_)
         {
            _loc5_.push(_loc3_);
            return _loc5_;
         }
         _loc7_ = 0;
         while(_loc7_ < this._entitys.length)
         {
            _loc4_ = this._entitys[_loc7_];
            if(!_loc4_.isDie)
            {
               _loc6_ = _loc4_.getComponent(CharEntity) as CharEntity;
               if(!(_loc6_ && _loc6_.userVo.charId == 700306))
               {
                  if(!(_loc6_ && _loc6_.userVo.charId == 71001))
                  {
                     if(!(_loc6_ && _loc6_.manConfig && _loc6_.manConfig.isHatredZero))
                     {
                        if(_loc4_.campId != _loc2_ && _loc4_.tags.indexOf("man") > -1)
                        {
                           _loc5_.push(_loc4_);
                        }
                     }
                  }
               }
            }
            _loc7_++;
         }
         return _loc5_;
      }
      
      public function getManNoMeCampPlayerPriority(param1:GameObject, param2:int = -1, param3:Boolean = false) : Vector.<GameObject>
      {
         var _loc5_:int = 0;
         var _loc6_:GameObject = null;
         var _loc9_:GameObject = null;
         var _loc10_:int = 0;
         var _loc13_:CharEntity = null;
         var _loc8_:UserVO = null;
         var _loc11_:HatredVO = null;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         if(param2 != -1)
         {
            _loc5_ = param2;
         }
         else
         {
            _loc5_ = param1.campId;
         }
         var _loc12_:Vector.<GameObject> = new Vector.<GameObject>();
         _loc10_ = 0;
         for(; _loc10_ < this._entitys.length; _loc10_++)
         {
            _loc6_ = this._entitys[_loc10_];
            if(!_loc6_.isDie)
            {
               _loc13_ = _loc6_.getComponent(CharEntity) as CharEntity;
               if(!(_loc13_ && _loc13_.userVo.charId == 700306))
               {
                  if(!(_loc13_ && _loc13_.userVo.charId == 71001))
                  {
                     if(!(_loc13_ && _loc13_.manConfig && _loc13_.manConfig.isHatredZero))
                     {
                        if(!(_loc13_ && _loc13_.isHide && !param3))
                        {
                           if(_loc13_ && _loc13_.userVo)
                           {
                              _loc8_ = _loc13_.userVo as UserVO;
                              if(_loc8_ && _loc8_.isRobot && _loc8_.isUnionBossFriend)
                              {
                                 continue;
                              }
                           }
                           if(_loc6_.campId != _loc5_ && _loc6_.tags.indexOf("man") > -1)
                           {
                              if(_loc6_.tags.indexOf("player") > -1 && _loc13_ && _loc13_.userVo.type == "role")
                              {
                                 if(_loc9_)
                                 {
                                    _loc11_ = getEntityHatred(param1);
                                    _loc4_ = 0;
                                    _loc7_ = 0;
                                    if(_loc11_)
                                    {
                                       _loc4_ = _loc11_.getHatredTotal(_loc9_);
                                       _loc7_ = _loc11_.getHatredTotal(_loc6_);
                                    }
                                    if(_loc7_ > _loc4_)
                                    {
                                       _loc12_.unshift(_loc6_);
                                       _loc9_ = _loc6_;
                                    }
                                    else
                                    {
                                       _loc12_.splice(1,0,_loc6_);
                                    }
                                 }
                                 else
                                 {
                                    _loc12_.unshift(_loc6_);
                                    _loc9_ = _loc6_;
                                 }
                              }
                              else
                              {
                                 _loc12_.push(_loc6_);
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
         return _loc12_;
      }
      
      public function getManInNearViewBySeek(param1:Vector2D, param2:int) : GameObject
      {
         var _loc7_:Vector.<GameObject> = undefined;
         var _loc5_:GameObject = null;
         var _loc4_:GameObject = null;
         var _loc8_:int = 0;
         var _loc6_:Number = NaN;
         if(param2 == 1)
         {
            _loc7_ = _camp2;
         }
         else
         {
            _loc7_ = _camp1;
         }
         var _loc3_:Number = 1.7976931348623157e+308;
         _loc8_ = 0;
         while(_loc8_ < _loc7_.length)
         {
            _loc5_ = _loc7_[_loc8_];
            _loc6_ = _loc5_.Position.dist(param1);
            if(_loc6_ < _loc3_)
            {
               _loc3_ = _loc6_;
               _loc4_ = _loc5_;
            }
            _loc8_++;
         }
         return _loc4_;
      }
      
      public function getManInFrontNearNoMeCamp(param1:int, param2:int, param3:Number, param4:Boolean) : GameObject
      {
         var _loc8_:GameObject = null;
         var _loc12_:int = 0;
         var _loc7_:GameObject = null;
         var _loc11_:int = 0;
         var _loc10_:Vector.<GameObject> = getManNoMeCamp(param2,param4);
         var _loc9_:Vector.<GameObject> = new Vector.<GameObject>();
         var _loc6_:Rectangle = new Rectangle(0,0,940,590);
         if(_levelInfo && _levelInfo.isMultiplayer)
         {
            _loc6_ = null;
         }
         _loc12_ = 0;
         while(_loc12_ < _loc10_.length)
         {
            _loc8_ = _loc10_[_loc12_];
            if(_loc8_.tags.indexOf("man") > -1)
            {
               if(!_loc6_)
               {
                  _loc9_.push(_loc8_);
               }
               else if(_loc6_.containsPoint(_loc8_.localToGlobal(new Point())))
               {
                  _loc9_.push(_loc8_);
               }
            }
            _loc12_++;
         }
         if(_loc9_.length > 0)
         {
            _loc10_ = _loc9_;
         }
         var _loc5_:Number = 1.7976931348623157e+308;
         _loc11_ = 0;
         while(_loc11_ < _loc10_.length)
         {
            _loc8_ = _loc10_[_loc11_];
            if(_loc8_.tags.indexOf("man") > -1)
            {
               if(param1 == 1)
               {
                  if(_loc8_.Position.x >= param3)
                  {
                     if(_loc8_.Position.x - param3 < _loc5_)
                     {
                        _loc5_ = _loc8_.Position.x - param3;
                        _loc7_ = _loc8_;
                     }
                  }
               }
               else if(param1 == -1)
               {
                  if(_loc8_.Position.x <= param3)
                  {
                     if(param3 - _loc8_.Position.x < _loc5_)
                     {
                        _loc5_ = param3 - _loc8_.Position.x;
                        _loc7_ = _loc8_;
                     }
                  }
               }
            }
            _loc11_++;
         }
         return _loc7_;
      }
      
      public function getManInBackNearNoMeCamp(param1:int, param2:int, param3:Number, param4:Boolean) : GameObject
      {
         var _loc8_:GameObject = null;
         var _loc12_:int = 0;
         var _loc7_:GameObject = null;
         var _loc11_:int = 0;
         var _loc10_:Vector.<GameObject> = getManNoMeCamp(param2,param4);
         var _loc9_:Vector.<GameObject> = new Vector.<GameObject>();
         var _loc6_:Rectangle = new Rectangle(0,0,940,590);
         if(_levelInfo && _levelInfo.isMultiplayer)
         {
            _loc6_ = null;
         }
         _loc12_ = 0;
         while(_loc12_ < _loc10_.length)
         {
            _loc8_ = _loc10_[_loc12_];
            if(_loc8_.tags.indexOf("man") > -1)
            {
               if(!_loc6_)
               {
                  _loc9_.push(_loc8_);
               }
               else if(_loc6_.containsPoint(_loc8_.localToGlobal(new Point())))
               {
                  _loc9_.push(_loc8_);
               }
            }
            _loc12_++;
         }
         if(_loc9_.length > 0)
         {
            _loc10_ = _loc9_;
         }
         var _loc5_:Number = 1.7976931348623157e+308;
         _loc11_ = 0;
         while(_loc11_ < _loc10_.length)
         {
            _loc8_ = _loc10_[_loc11_];
            if(_loc8_.tags.indexOf("man") > -1)
            {
               if(param1 == 1)
               {
                  if(_loc8_.Position.x <= param3)
                  {
                     if(param3 - _loc8_.Position.x < _loc5_)
                     {
                        _loc5_ = param3 - _loc8_.Position.x;
                        _loc7_ = _loc8_;
                     }
                  }
               }
               else if(param1 == -1)
               {
                  if(_loc8_.Position.x >= param3)
                  {
                     if(_loc8_.Position.x - param3 < _loc5_)
                     {
                        _loc5_ = _loc8_.Position.x - param3;
                        _loc7_ = _loc8_;
                     }
                  }
               }
            }
            _loc11_++;
         }
         return _loc7_;
      }
      
      public function getManInRectNearNoMeCamp(param1:Rectangle, param2:int, param3:Number, param4:Boolean) : GameObject
      {
         var _loc7_:GameObject = null;
         var _loc6_:GameObject = null;
         var _loc9_:int = 0;
         var _loc8_:Vector.<GameObject> = getManNoMeCamp(param2,param4);
         var _loc5_:Number = 1.7976931348623157e+308;
         _loc9_ = 0;
         while(_loc9_ < _loc8_.length)
         {
            _loc7_ = _loc8_[_loc9_];
            if(_loc7_.tags.indexOf("man") > -1)
            {
               if(param1.contains(_loc7_.Position.x,_loc7_.Position.y))
               {
                  if(Math.abs(_loc7_.Position.x - param3) < _loc5_)
                  {
                     _loc5_ = Math.abs(_loc7_.Position.x - param3);
                     _loc6_ = _loc7_;
                  }
               }
            }
            _loc9_++;
         }
         return _loc6_;
      }
      
      public function getManInRectNearNoMeCampPlayer(param1:Rectangle, param2:GameObject) : GameObject
      {
         var _loc5_:GameObject = null;
         var _loc4_:GameObject = null;
         var _loc7_:int = 0;
         var _loc6_:Vector.<GameObject> = getManNoMeCampPlayerPriority(param2);
         var _loc3_:Number = 1.7976931348623157e+308;
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc5_ = _loc6_[_loc7_];
            if(_loc5_.tags.indexOf("man") > -1)
            {
               if(param1.contains(_loc5_.Position.x,_loc5_.Position.y))
               {
                  if(_loc5_.tags.indexOf("player") > -1)
                  {
                     return _loc5_;
                  }
                  if(Math.abs(_loc5_.Position.x - param2.Position.x) < _loc3_)
                  {
                     _loc3_ = Math.abs(_loc5_.Position.x - param2.Position.x);
                     _loc4_ = _loc5_;
                  }
               }
            }
            _loc7_++;
         }
         return _loc4_;
      }
      
      public function getManMeCampByMinHp(param1:int) : GameObject
      {
         var _loc4_:GameObject = null;
         var _loc3_:GameObject = null;
         var _loc8_:int = 0;
         var _loc5_:CharEntity = null;
         var _loc2_:Number = 1.7976931348623157e+308;
         var _loc7_:Vector.<GameObject> = getManMeCamp(param1);
         var _loc6_:Vector.<GameObject> = new Vector.<GameObject>();
         _loc8_ = 0;
         while(_loc8_ < _loc7_.length)
         {
            _loc3_ = _loc7_[_loc8_];
            if(_loc3_.tags.indexOf("man") > -1)
            {
               _loc5_ = _loc3_.getComponent(CharEntity) as CharEntity;
               if(_loc5_ && _loc5_.userVo)
               {
                  if(_loc5_.userVo.hp < _loc2_)
                  {
                     _loc4_ = _loc3_;
                     _loc2_ = _loc5_.userVo.hp;
                  }
               }
            }
            _loc8_++;
         }
         return _loc4_;
      }
      
      public function getMansInRectMeCamp(param1:Rectangle, param2:int) : Vector.<GameObject>
      {
         var _loc4_:GameObject = null;
         var _loc7_:int = 0;
         var _loc6_:Vector.<GameObject> = getManMeCamp(param2);
         var _loc5_:Vector.<GameObject> = new Vector.<GameObject>();
         var _loc3_:Number = 1.7976931348623157e+308;
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc4_ = _loc6_[_loc7_];
            if(_loc4_.tags.indexOf("man") > -1)
            {
               if(param1.contains(_loc4_.Position.x,_loc4_.Position.y))
               {
                  _loc5_.push(_loc4_);
               }
            }
            _loc7_++;
         }
         return _loc5_;
      }
      
      public function getManInFrontFarNoMeCamp(param1:int, param2:int, param3:Number, param4:*) : GameObject
      {
         var _loc7_:GameObject = null;
         var _loc6_:GameObject = null;
         var _loc9_:int = 0;
         var _loc8_:Vector.<GameObject> = getManNoMeCamp(param2,param4);
         var _loc5_:Number = 0;
         _loc9_ = 0;
         while(_loc9_ < _loc8_.length)
         {
            _loc7_ = _loc8_[_loc9_];
            if(_loc7_.tags.indexOf("man") > -1)
            {
               if(param1 == 1)
               {
                  if(_loc7_.Position.x >= param3)
                  {
                     if(_loc7_.Position.x - param3 > _loc5_)
                     {
                        _loc5_ = _loc7_.Position.x - param3;
                        _loc6_ = _loc7_;
                     }
                  }
               }
               else if(param1 == -1)
               {
                  if(_loc7_.Position.x <= param3)
                  {
                     if(param3 - _loc7_.Position.x > _loc5_)
                     {
                        _loc5_ = param3 - _loc7_.Position.x;
                        _loc6_ = _loc7_;
                     }
                  }
               }
            }
            _loc9_++;
         }
         return _loc6_;
      }
      
      public function getManInView(param1:IEntity) : Vector.<IEntity>
      {
         var _loc4_:Vector.<GameObject> = undefined;
         var _loc3_:IEntity = null;
         var _loc6_:int = 0;
         var _loc5_:int = 1;
         if(_loc5_ == 1)
         {
            _loc4_ = _camp2;
         }
         else
         {
            _loc4_ = _camp1;
         }
         var _loc2_:Vector.<IEntity> = new Vector.<IEntity>();
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc6_] as IEntity;
            _loc6_++;
         }
         return _loc2_;
      }
      
      public function checkInRance(param1:Vector2D, param2:Vector2D, param3:Vector2D, param4:Rectangle, param5:Rectangle, param6:Vector2D = null) : Boolean
      {
         var _loc9_:Boolean = false;
         if(!rec12)
         {
            rec12 = new Rectangle(param1.x,param1.y);
         }
         else
         {
            rec12.x = param1.x;
            rec12.y = param1.y;
         }
         rec12.width = param4.width;
         rec12.height = param4.height;
         if(param3.x > 0)
         {
            rec12.x = param1.x + param4.x;
         }
         else
         {
            rec12.x = param1.x + param4.right * -1;
         }
         rec12.y = param1.y + param4.y;
         var _loc7_:Rectangle = param5.clone();
         if(param6 != null)
         {
            if(param6.x == -1)
            {
               _loc7_.x += -param5.right;
            }
            else
            {
               _loc7_.x += param5.x;
            }
         }
         _loc7_.x += param2.x;
         _loc7_.y += param2.y;
         _loc7_.x = param2.x;
         _loc7_.y = param2.y + param5.y;
         _loc7_.width = _loc7_.width;
         _loc7_.height = _loc7_.height;
         if(param6 != null)
         {
            if(param6.x == -1)
            {
               _loc7_.x += -param5.right;
            }
            else
            {
               _loc7_.x += param5.x;
            }
         }
         _loc9_ = rec12.intersects(_loc7_);
         var _loc8_:Boolean = false;
         if(_loc8_)
         {
            if(ss)
            {
               ss.graphics.clear();
            }
            ss = new Shape();
            ss.graphics.beginFill(16776960,0.5);
            ss.graphics.drawRect(rec12.x,rec12.y,rec12.width,rec12.height);
            ss.graphics.endFill();
            GameFrame.scene.addChild(ss);
         }
         return _loc9_;
      }
      
      public function checkInRanceByRectangle(param1:Vector2D, param2:Rectangle, param3:Vector2D, param4:Rectangle) : Boolean
      {
         var _loc7_:Boolean = false;
         if(!rec12)
         {
            rec12 = new Rectangle(param1.x,param1.y);
         }
         else
         {
            rec12.x = param1.x;
            rec12.y = param1.y;
         }
         rec12.width = param2.width;
         rec12.height = param2.height;
         if(param3.x > 0)
         {
            rec12.x = param1.x + param2.x;
         }
         else
         {
            rec12.x = param1.x + param2.right * -1;
         }
         rec12.y = param1.y + param2.y;
         var _loc5_:Rectangle = param4;
         _loc7_ = rec12.intersects(_loc5_);
         var _loc6_:Boolean = false;
         if(_loc6_)
         {
            if(ss)
            {
               ss.graphics.clear();
            }
            ss = new Shape();
            ss.graphics.beginFill(16776960,0.5);
            ss.graphics.drawRect(rec12.x,rec12.y,rec12.width,rec12.height);
            ss.graphics.endFill();
            GameFrame.scene.addChild(ss);
         }
         return _loc7_;
      }
      
      public function getManInSeekRangeView(param1:IEntity) : Vector.<IEntity>
      {
         var _loc4_:Vector.<GameObject> = undefined;
         var _loc3_:IEntity = null;
         var _loc6_:int = 0;
         var _loc5_:int = 1;
         if(_loc5_ == 1)
         {
            _loc4_ = _camp2;
         }
         else
         {
            _loc4_ = _camp1;
         }
         var _loc2_:Vector.<IEntity> = new Vector.<IEntity>();
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc6_] as IEntity;
            _loc6_++;
         }
         return _loc2_;
      }
      
      public function getManInDist(param1:GameObject, param2:int, param3:*) : Vector.<GameObject>
      {
         var _loc10_:int = 0;
         var _loc6_:GameObject = null;
         var _loc8_:Vector2D = null;
         var _loc7_:Number = NaN;
         var _loc5_:Vector.<GameObject> = new Vector.<GameObject>();
         var _loc9_:Vector.<GameObject> = getManNoMeCamp(param1.campId,param3);
         var _loc4_:Vector2D = param1.Position.clone();
         _loc10_ = 0;
         while(_loc10_ < _loc9_.length)
         {
            _loc6_ = _loc9_[_loc10_];
            _loc8_ = _loc6_.Position.clone();
            _loc7_ = _loc4_.dist(_loc8_);
            if(_loc7_ < param2)
            {
               _loc5_.push(_loc6_);
            }
            _loc10_++;
         }
         return _loc5_;
      }
      
      public function getManInViewRange(param1:IEntity) : Vector.<IEntity>
      {
         return null;
      }
      
      public function getEnemyManInViewRange(param1:IEntity) : Vector.<IEntity>
      {
         return null;
      }
      
      private function getInViewRance(param1:IEntity, param2:int, param3:int) : Vector.<IEntity>
      {
         var _loc5_:IEntity = null;
         var _loc6_:int = 0;
         var _loc4_:Vector.<IEntity> = new Vector.<IEntity>();
         _loc6_ = 0;
         while(_loc6_ < _entitys.length)
         {
            _loc5_ = _entitys[_loc6_] as IEntity;
            _loc6_++;
         }
         return _loc4_;
      }
      
      public function getManInRect(param1:Rectangle, param2:int) : Vector.<IEntity>
      {
         var _loc4_:IEntity = null;
         var _loc6_:Vector.<GameObject> = undefined;
         var _loc7_:int = 0;
         var _loc5_:Point = null;
         var _loc3_:Vector.<IEntity> = new Vector.<IEntity>();
         if(param2 == 1)
         {
            _loc6_ = _camp1;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc4_ = _loc6_[_loc7_] as IEntity;
            _loc5_ = new Point(_loc4_.GetPosition().x,_loc4_.GetPosition().y);
            if(param1.containsPoint(_loc5_))
            {
               _loc3_.push(_loc4_);
            }
            _loc7_++;
         }
         return _loc3_;
      }
      
      public function advanceTime(param1:Number) : void
      {
         checkHurtManData();
         if(IsBitmapHit)
         {
            checkCollide();
         }
         clearToDie();
         _secTime += param1;
         if(_secTime >= 1000)
         {
            _secTime -= 1000;
         }
      }
      
      private function clearToDie() : void
      {
         var _loc1_:IEntity = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _toDieVec.length)
         {
            _loc1_ = _toDieVec[_loc2_];
            removeEntityByUid(_loc1_.Id,true);
            _loc2_++;
         }
         _toDieVec.length = 0;
      }
      
      private function checkCollide() : void
      {
      }
      
      public function calBaoJiDamageAdd(param1:UserVO, param2:UserVO, param3:SkillParam) : Number
      {
         return 0;
      }
      
      public function calDamage(param1:UserVOBase, param2:UserVOBase, param3:SkillParam, param4:Boolean, param5:Boolean = false) : DamageInfoParam
      {
         var _loc7_:* = null;
         var _loc8_:SkillConfigVO = param3.skillConfig;
         var _loc6_:int = 0;
         _loc6_ = Math.round((param1.atk - param2.phyDef) * (1 + _loc8_.skillAdd));
         if(_loc6_ <= 0)
         {
            _loc6_ = 1;
         }
         _loc6_ = 1;
         _loc7_.type = 0;
         _loc7_.value = _loc6_;
         return _loc7_;
      }
      
      public function calXP(param1:UserVOBase, param2:UserVOBase, param3:SkillConfigVO) : int
      {
         return 0;
      }
      
      public function getBattleTime() : int
      {
         var _loc1_:Number = getTimer() - _startTime;
         return int(_loc1_ / 1000);
      }
      
      public function start() : void
      {
         _startTime = getTimer();
      }
      
      public function addEntityToDie(param1:IEntity) : void
      {
         _toDieVec.push(param1);
      }
      
      public function getDropBy(param1:Array, param2:Array) : int
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = getRandom("getDropBy") * 100;
         _loc5_ = 0;
         while(_loc5_ < param2.length)
         {
            _loc3_ = int(param2[_loc5_]);
            if(_loc4_ < _loc3_)
            {
               return param1[_loc5_];
            }
            _loc5_++;
         }
         return -1;
      }
      
      public function removeAllEntity() : void
      {
         var _loc2_:int = 0;
         var _loc1_:GameObject = null;
         _loc2_ = _entitys.length - 1;
         while(_loc2_ >= 0)
         {
            _loc1_ = _entitys[_loc2_];
            _loc1_.Destroy();
            _loc2_--;
         }
         _entitys.length = 0;
         _camp1.length = 0;
         _camp1Att.length = 0;
         _camp2.length = 0;
         _camp2Att.length = 0;
      }
      
      public function resetAttackedTotalNum(param1:Number, param2:int, param3:int) : void
      {
      }
      
      public function setAttackedTotalNum(param1:Number, param2:int, param3:Number, param4:Number) : void
      {
         if(_attackedTotalNum.hasOwnProperty(param1) == false)
         {
            _attackedTotalNum[param1] = {};
         }
         if(_attackedTotalNum[param1].hasOwnProperty(param2) == false)
         {
            _attackedTotalNum[param1][param2] = {};
         }
         if(_attackedTotalNum[param1][param2].hasOwnProperty(param3) == false)
         {
            _attackedTotalNum[param1][param2][param3] = 0;
         }
         var _loc5_:Number = param3;
         var _loc6_:Number = _attackedTotalNum[param1][param2][_loc5_] + param4;
         _attackedTotalNum[param1][param2][_loc5_] = _loc6_;
      }
      
      public function getAttackedTotalNum(param1:Number, param2:int, param3:Number) : int
      {
         if(_attackedTotalNum.hasOwnProperty(param1))
         {
            if(_attackedTotalNum[param1].hasOwnProperty(param2))
            {
               if(_attackedTotalNum[param1][param2].hasOwnProperty(param3))
               {
                  return _attackedTotalNum[param1][param2][param3];
               }
            }
         }
         return 0;
      }
      
      public function setAttackedTime(param1:Number, param2:int, param3:Number, param4:Number) : void
      {
         if(_attackedTime.hasOwnProperty(param1) == false)
         {
            _attackedTime[param1] = {};
         }
         if(_attackedTime[param1].hasOwnProperty(param2) == false)
         {
            _attackedTime[param1][param2] = {};
         }
         if(_attackedTime[param1][param2].hasOwnProperty(param3) == false)
         {
            _attackedTime[param1][param2][param3] = 0;
         }
         _attackedTime[param1][param2][param3] = param4;
      }
      
      public function getAttackedTime(param1:Number, param2:int, param3:Number) : Number
      {
         if(_attackedTotalNum.hasOwnProperty(param1))
         {
            if(_attackedTime[param1].hasOwnProperty(param2))
            {
               if(_attackedTime[param1][param2].hasOwnProperty(param3))
               {
                  return _attackedTime[param1][param2][param3];
               }
            }
         }
         return 0;
      }
      
      public function swapManLayerChild() : void
      {
      }
      
      public function getMonsterTotalNum() : int
      {
         return _monsterTotal;
      }
      
      public function getCurrentMonsterTotal() : int
      {
         return _currentMonsterTotal;
      }
      
      public function getHatredEntity(param1:GameObject) : GameObject
      {
         var _loc2_:HatredVO = null;
         _loc2_ = _hatredDict[param1.Id];
         if(_loc2_)
         {
            return _loc2_.getMax();
         }
         return null;
      }
      
      public function getEntityHatred(param1:GameObject) : HatredVO
      {
         var _loc2_:* = null;
         return _hatredDict[param1.Id];
      }
      
      public function addHatredEntity(param1:GameObject, param2:GameObject, param3:int) : void
      {
         var _loc5_:ManEntity = null;
         var _loc4_:HatredVO = null;
         if(param2)
         {
            _loc5_ = param2.getComponent(ManEntity) as ManEntity;
            if(_loc5_ && _loc5_.manConfig && _loc5_.manConfig.isHatredZero)
            {
               return;
            }
            if(_loc5_ && _loc5_.manConfig && _loc5_.manConfig.id == 2034)
            {
               return;
            }
         }
         if(_hatredDict.hasOwnProperty(param1.Id) == false)
         {
            _loc4_ = new HatredVO();
            _loc4_.id = param1.Id;
            _hatredDict[param1.Id] = _loc4_;
         }
         _loc4_ = _hatredDict[param1.Id];
         _loc4_.addHatred(param2,param3);
      }
      
      public function removeHatredEntity(param1:GameObject, param2:GameObject) : void
      {
         var _loc3_:HatredVO = null;
         _loc3_ = _hatredDict[param1.Id];
         if(_loc3_)
         {
            _loc3_.removeHatred(param2);
         }
      }
      
      public function removeMeHatredEntity(param1:GameObject) : Vector.<GameObject>
      {
         var _loc6_:* = null;
         var _loc2_:GameObject = null;
         var _loc7_:int = 0;
         var _loc4_:Boolean = false;
         var _loc3_:CharEntity = param1.getComponent(CharEntity) as CharEntity;
         if(_loc3_ && _loc3_.hasNoHideEffect())
         {
            _loc4_ = true;
         }
         var _loc5_:Vector.<GameObject> = getManNoMeCampCotainFairy(param1.campId,_loc4_);
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc2_ = _loc5_[_loc7_];
            removeHatredEntity(_loc2_,param1);
            _loc7_++;
         }
         return _loc5_;
      }
      
      public function clearMeHatredEntity(param1:GameObject) : void
      {
         var _loc3_:HatredVO = null;
         var _loc2_:Array = null;
         _loc3_ = _hatredDict[param1.Id];
         if(_loc3_)
         {
            _loc2_ = _loc3_.getAllHatred();
            _loc2_.length = 0;
         }
      }
      
      public function reHatredEntity(param1:GameObject, param2:Vector.<GameObject>) : void
      {
         var _loc7_:HatredVO = null;
         var _loc9_:Array = null;
         var _loc6_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:* = undefined;
         var _loc5_:Boolean = false;
         var _loc8_:int = 0;
         _loc7_ = _hatredDict[param1.Id];
         if(_loc7_)
         {
            _loc9_ = [];
            _loc6_ = _loc7_.getAllHatred();
            _loc4_ = 0;
            while(_loc4_ < _loc6_.length)
            {
               _loc3_ = _loc6_[_loc4_];
               _loc5_ = param2.indexOf(_loc3_.gameObject) > -1;
               if(!_loc5_)
               {
                  _loc9_.push(_loc3_.gameObject);
               }
               _loc4_++;
            }
            _loc8_ = 0;
            while(_loc8_ < _loc9_.length)
            {
               _loc7_.removeHatred(_loc9_[_loc8_]);
               _loc8_++;
            }
         }
      }
      
      public function buildScreenStart(param1:Vector.<ObjectVO>) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ObjectVO = null;
         var _loc2_:ScreenRangeConfigVO = null;
         if(levelInfo.Config.screenStart)
         {
            levelInfo.Config.screenStart.length = 0;
         }
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = param1[_loc4_];
            _loc2_ = new ScreenRangeConfigVO(_loc3_.properties.screen,_loc3_.name,_loc3_.x,_loc3_.y,_loc3_.width,_loc3_.height,_loc3_.properties.wallDirOnInit,_loc3_.properties.wallDirOnPass,_loc3_.properties.wallDirOnIn);
            _loc2_.showTip = true;
            if(_loc3_.properties.hasOwnProperty("showTip"))
            {
               _loc2_.showTip = _loc3_.properties.showTip;
            }
            _loc2_.tipLink = "goNextScreen_a";
            if(_loc3_.properties.hasOwnProperty("tipLink"))
            {
               _loc2_.tipLink = _loc3_.properties.tipLink;
            }
            _loc2_.objectVo = _loc3_;
            levelInfo.Config.add_screenStart(_loc2_);
            _loc4_++;
         }
         levelInfo.Config.screenStart.sort(sortFunc);
      }
      
      public function buildRevivePoint(param1:Vector.<ObjectVO>) : void
      {
         var _loc5_:int = 0;
         var _loc4_:ObjectVO = null;
         var _loc3_:int = 0;
         var _loc2_:ResurrectionPoint = null;
         if(levelInfo.Config.resurrectionPoints)
         {
            levelInfo.Config.resurrectionPoints.length = 0;
         }
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc4_ = param1[_loc5_];
            _loc3_ = 0;
            if(_loc4_.properties.hasOwnProperty("screen"))
            {
               _loc3_ = int(_loc4_.properties["screen"]);
            }
            _loc2_ = new ResurrectionPoint(_loc3_,_loc4_.getCenter().x,_loc4_.getCenter().y,_loc4_.properties["attachToName"],_loc4_.name);
            levelInfo.Config.add_resurrectionPoints(_loc2_);
            _loc5_++;
         }
      }
      
      private function sortFunc(param1:ScreenRangeConfigVO, param2:ScreenRangeConfigVO) : int
      {
         if(param1.screen > param2.screen)
         {
            return 1;
         }
         if(param1.screen < param2.screen)
         {
            return -1;
         }
         return 0;
      }
      
      public function getMeAllRoleDead() : Boolean
      {
         return false;
      }
      
      public function getAllMonsterDead() : Boolean
      {
         return false;
      }
      
      public function getBossDead() : Boolean
      {
         return false;
      }
      
      public function getHurtEffectAll(param1:Point) : *
      {
         return null;
      }
      
      public function pushHurtEffectAll(param1:HurtEffect) : void
      {
      }
      
      public function getLevelUpgrade() : *
      {
         return null;
      }
      
      public function calProtectPoint(param1:UserVOBase, param2:SkillConfigVO, param3:Number = 1, param4:Boolean = false) : int
      {
         return 0;
      }
      
      public function resetProtectPoint(param1:UserVOBase) : void
      {
      }
      
      public function getEntityByCharId(param1:int) : GameObject
      {
         var _loc4_:int = 0;
         var _loc2_:GameObject = null;
         var _loc3_:CharEntity = null;
         _loc4_ = 0;
         while(_loc4_ < _entitys.length)
         {
            _loc2_ = _entitys[_loc4_];
            if(_loc2_ && _loc2_.isDie == false)
            {
               _loc3_ = _loc2_.getComponent(CharEntity) as CharEntity;
               if(_loc3_)
               {
                  if(_loc3_.manConfig.id == param1)
                  {
                     return _loc2_;
                  }
               }
            }
            _loc4_++;
         }
         return null;
      }
      
      public function getEntitysByCharId(param1:int) : Vector.<CharEntity>
      {
         var _loc5_:int = 0;
         var _loc3_:GameObject = null;
         var _loc4_:CharEntity = null;
         var _loc2_:Vector.<CharEntity> = new Vector.<CharEntity>();
         _loc5_ = 0;
         while(_loc5_ < _entitys.length)
         {
            _loc3_ = _entitys[_loc5_];
            if(_loc3_ && _loc3_.isDie == false)
            {
               _loc4_ = _loc3_.getComponent(CharEntity) as CharEntity;
               if(_loc4_ && _loc4_.isDie == false && _loc4_.deleted == false)
               {
                  if(_loc4_.manConfig.id == param1 && _loc2_.indexOf(_loc4_) < 0)
                  {
                     _loc2_.push(_loc4_);
                  }
               }
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      public function getEntityByUserVo(param1:UserVOBase) : GameObject
      {
         var _loc4_:int = 0;
         var _loc2_:GameObject = null;
         var _loc3_:CharEntity = null;
         _loc4_ = 0;
         while(_loc4_ < _entitys.length)
         {
            _loc2_ = _entitys[_loc4_];
            if(_loc2_ && _loc2_.isDie == false)
            {
               _loc3_ = _loc2_.getComponent(CharEntity) as CharEntity;
               if(_loc3_)
               {
                  if(_loc3_.userVo == param1)
                  {
                     return _loc2_;
                  }
               }
            }
            _loc4_++;
         }
         return null;
      }
      
      public function getEntityByUservoId(param1:int) : GameObject
      {
         var _loc4_:int = 0;
         var _loc2_:GameObject = null;
         var _loc3_:CharEntity = null;
         _loc4_ = 0;
         while(_loc4_ < _entitys.length)
         {
            _loc2_ = _entitys[_loc4_];
            if(_loc2_ && _loc2_.isDie == false)
            {
               _loc3_ = _loc2_.getComponent(CharEntity) as CharEntity;
               if(_loc3_)
               {
                  if(_loc3_.userVo.Id == param1)
                  {
                     return _loc2_;
                  }
               }
            }
            _loc4_++;
         }
         return null;
      }
      
      public function getPlayerByUserId(param1:Number, param2:int) : GameObject
      {
         var _loc5_:int = 0;
         var _loc3_:GameObject = null;
         var _loc4_:CharEntity = null;
         _loc5_ = 0;
         while(_loc5_ < _entitys.length)
         {
            _loc3_ = _entitys[_loc5_];
            if(_loc3_ && _loc3_.isDie == false && _loc3_.tags.indexOf("man") > -1 && _loc3_.tags.indexOf("player") > -1)
            {
               _loc4_ = _loc3_.getComponent(CharEntity) as CharEntity;
               if(_loc4_)
               {
                  if(_loc4_.userVo.userId == param1 && _loc4_.userVo.ps == param2)
                  {
                     return _loc3_;
                  }
               }
            }
            _loc5_++;
         }
         return null;
      }
      
      public function getEntityByUservoUId(param1:Number) : GameObject
      {
         var _loc4_:int = 0;
         var _loc2_:GameObject = null;
         var _loc3_:CharEntity = null;
         _loc4_ = 0;
         while(_loc4_ < _entitys.length)
         {
            _loc2_ = _entitys[_loc4_];
            if(_loc2_ && _loc2_.isDie == false)
            {
               _loc3_ = _loc2_.getComponent(CharEntity) as CharEntity;
               if(_loc3_)
               {
                  if(_loc3_.userVo.userId == param1)
                  {
                     return _loc2_;
                  }
               }
            }
            _loc4_++;
         }
         return null;
      }
      
      public function removeMonsterResource() : void
      {
         var _loc1_:* = undefined;
      }
      
      public function removeMapResource() : void
      {
      }
      
      public function getPropResourceIdById(param1:int) : int
      {
         return 0;
      }
      
      public function clearProtectPointSKill(param1:UserVOBase) : void
      {
      }
      
      public function GetAtkDmgRate(param1:Number, param2:Number) : Number
      {
         var _loc3_:Number = param2 - param1;
         var _loc4_:Number = 0;
         if(_loc3_ > 0)
         {
            _loc4_ = _loc3_ / (_loc3_ + 100);
         }
         else if(_loc3_ < 0)
         {
            _loc4_ = _loc3_ / 100;
         }
         _loc4_ = 1 - _loc4_;
         return MathUtils.decimal(_loc4_,3);
      }
      
      public function SetP2Position(param1:GameObject) : void
      {
      }
      
      public function addUseMagicWeaponCnt(param1:int) : void
      {
         if(this.levelInfo)
         {
            this.levelInfo.useMagicWeaponCnt += param1;
         }
      }
      
      public function addUseBossCardCnt(param1:int) : void
      {
         if(this.levelInfo)
         {
            this.levelInfo.useBossCardCnt += param1;
         }
      }
      
      public function logPetPk(param1:UserVOBase, param2:Number) : void
      {
      }
      
      public function logPetPkAddHP(param1:UserVOBase, param2:Number) : void
      {
      }
      
      public function getLvNoLimitPosition() : Boolean
      {
         return false;
      }
      
      public function isPersonalView() : Boolean
      {
         return _levelInfo.Config.personalView == true;
      }
      
      public function getIsHeTiInBattle(param1:*) : Boolean
      {
         return false;
      }
   }
}

