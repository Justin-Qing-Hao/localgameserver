package com.wdcgame.engine.managers
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.controls.TriggerMonsterControl;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.LevelParam;
   import com.wdcgame.engine.model.MonsterBirthVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import com.wdcgame.utils.StringUtil;
   import com.wdcgame.utils.Vector2D;
   import com.ywxgame.models.manager.ActivityManager;
   import com.ywxgame.models.manager.EventManager;
   import flash.display.Shape;
   import flash.display.Stage;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import localfix.StageDetails;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.proxys.DungeonActivityProxy;
   import models.vo.BattleLevelParam;
   import models.vo.module.ActivityCommon;
   
   public class ManCreateManager extends Singleton
   {
      
      public static const CREATE_MONSTER:String = "createMonster";
      
      public static const MONSTER_DEAD:String = "monsterDead";
      
      private var _births:Dictionary;
      
      private var _deleted:Boolean;
      
      private var _triggers:Vector.<TriggerMonsterVO> = new Vector.<TriggerMonsterVO>();
      
      private var _manData:Dictionary = new Dictionary();
      
      private var _funcs:Object = {};
      
      public function ManCreateManager()
      {
         super();
         _births = new Dictionary();
      }
      
      public static function getIns() : ManCreateManager
      {
         return Singleton.getIns(ManCreateManager);
      }
      
      public function init() : void
      {
         this.clear();
      }
      
      public function buildBirthFromObjectVo(param1:Vector.<ObjectVO>, param2:Object) : void
      {
         var _loc10_:*;
         var _loc19_:int;
         var _loc3_:int;
         var _loc5_:Object;
         var _loc6_:MonsterBirthVO;
         var _loc9_:Array;
         var _loc4_:Object = null;
         var _loc18_:int = 0;
         var _loc21_:ObjectVO = null;
         var _loc13_:MonsterBirthVO = null;
         var _loc20_:String = null;
         var _loc7_:Boolean = false;
         var _loc16_:int = 0;
         var _loc11_:int = 0;
         var _loc26_:LevelParam = null;
         var _loc12_:Array = null;
         var _loc22_:MonsterBirthVO = null;
         var _loc8_:Array = null;
         var _loc14_:int = 0;
         var _loc23_:Number = Number(NaN);
         var _loc15_:int = 0;
         var _loc17_:int = 0;
         var _loc24_:int = 0;
         _loc16_ = 0;
         _loc11_ = 0;
         var _loc27_:int = 0;
         var _loc25_:int = 0;
         var _loc28_:MonsterBirthVO = null;
         for(_loc10_ in _births)
         {
            delete _births[_loc10_];
         }
         _loc19_ = 0;
         _deleted = false;
         _loc3_ = 0;
         _loc18_ = 0;
         for(; _loc18_ < param1.length; _loc18_++)
         {
            _loc21_ = param1[_loc18_];
            _loc4_ = null;
            if(param2)
            {
               for each(_loc5_ in param2)
               {
                  if(_loc5_.id == _loc21_.properties.id)
                  {
                     _loc4_ = _loc5_;
                     break;
                  }
               }
               if(!_loc4_)
               {
                  continue;
               }
            }
            if(_loc21_.type == "manCreater")
            {
               _loc13_ = new MonsterBirthVO();
               _loc13_.buildFromObject(_loc21_.cloneToObject());
               _loc13_.properties = _loc21_.properties;
               _loc13_.createAfterPoint = _loc21_.properties["createAfterPoint"];
               _loc20_ = _loc21_.properties["createAfterPointDeadAll"];
               if(!_loc20_ || StringUtil.isWhitespace(_loc20_))
               {
                  _loc13_.createAfterPointDeadAll = [];
               }
               else
               {
                  _loc13_.createAfterPointDeadAll = _loc20_.split(";");
               }
               _loc13_.id = _loc21_.properties.id;
               _loc13_.interval = _loc21_.properties.interval;
               if(isNaN(_loc13_.interval))
               {
                  _loc13_.interval = 0;
               }
               _loc13_.mIds = String(_loc21_.properties.mIds).split(";");
               if(param2)
               {
                  _loc13_.mIds = [_loc4_.mid];
               }
               _loc13_.mNums = String(_loc21_.properties.mNums).split(";");
               _loc13_.mCreate = String(_loc21_.properties.mCreate).split(";");
               _loc13_.pos = _loc21_.properties.pos;
               _loc13_.direction = _loc21_.properties.direction;
               _loc13_.fixedDirection = _loc21_.properties.fixedDirection;
               _loc13_.delayTime = _loc21_.properties.delayTime;
               if(isNaN(_loc13_.delayTime))
               {
                  _loc13_.delayTime = 0;
               }
               if(isNaN(_loc13_.direction) || _loc13_.direction == 0)
               {
                  _loc13_.direction = 1;
               }
               _loc13_.includeScreen = true;
               if(_loc21_.properties.hasOwnProperty("includeScreen") && _loc21_.properties.includeScreen == false)
               {
                  _loc13_.includeScreen = false;
               }
               _loc13_.show_passStage = 0;
               if(_loc21_.properties.hasOwnProperty("show_passStage"))
               {
                  _loc13_.show_passStage = _loc21_.properties.show_passStage;
               }
               _loc13_.show_passTask = 0;
               if(_loc21_.properties.hasOwnProperty("show_passTask"))
               {
                  _loc13_.show_passTask = _loc21_.properties.show_passTask;
               }
               _loc13_.show_level = 0;
               if(_loc21_.properties.hasOwnProperty("show_level"))
               {
                  _loc13_.show_level = _loc21_.properties.show_level;
               }
               _loc13_.campId = 2;
               if(_loc21_.properties.hasOwnProperty("campId"))
               {
                  _loc13_.campId = _loc21_.properties["campId"];
               }
               _loc13_.isBoos = false;
               if(_loc21_.properties.hasOwnProperty("isBoss") && _loc21_.properties.isBoss == true)
               {
                  _loc13_.isBoos = true;
               }
               _loc13_.isNpc = false;
               if(_loc21_.properties.hasOwnProperty("isNpc") && _loc21_.properties.isNpc == true)
               {
                  _loc13_.isNpc = true;
               }
               _loc13_.isUnionBoss = false;
               if(_loc21_.properties.hasOwnProperty("isUnionBoss") && _loc21_.properties.isUnionBoss == true)
               {
                  _loc13_.isUnionBoss = true;
               }
               _loc13_.isWorldBoss = false;
               if(_loc21_.properties.hasOwnProperty("isWorldBoss") && _loc21_.properties.isWorldBoss == true)
               {
                  _loc13_.isWorldBoss = true;
               }
               _loc13_.enabledCheckPlatform = true;
               if(_loc21_.properties.hasOwnProperty("enabledCheckPlatform"))
               {
                  _loc13_.enabledCheckPlatform = _loc21_.properties.enabledCheckPlatform;
               }
               _loc13_.destroyAfterDead = false;
               if(_loc21_.properties.hasOwnProperty("destroyAfterDead"))
               {
                  _loc13_.destroyAfterDead = _loc21_.properties.destroyAfterDead;
               }
               if(_loc21_.properties.hasOwnProperty("noZsort"))
               {
                  _loc13_.noZsort = _loc21_.properties.noZsort;
               }
               _loc13_.total = 0;
               _loc13_.mArr = [];
               _loc7_ = false;
               if(_loc21_.properties.hasOwnProperty("mRandom"))
               {
                  if(_loc21_.properties.mRandom > 0)
                  {
                     _loc7_ = true;
                  }
               }
               if(!_loc7_)
               {
                  _loc16_ = 0;
                  while(_loc16_ < _loc13_.mIds.length)
                  {
                     _loc11_ = 0;
                     while(_loc11_ < _loc13_.mNums[_loc16_])
                     {
                        _loc13_.mArr.push(_loc13_.mIds[_loc16_]);
                        _loc11_++;
                     }
                     _loc16_++;
                  }
               }
               else
               {
                  _loc26_ = GameFrame.battleModelManager.levelInfo;
                  _loc12_ = [];
                  if(GameFrame.battleModelManager.levelInfo.randomMonsterBirth)
                  {
                     _loc12_ = GameFrame.battleModelManager.levelInfo.randomMonsterBirth[_loc13_.id] || [];
                  }
                  _loc13_.mArr = _loc12_.concat();
                  _loc13_;
               }
               StageDetails.applyBirth(_loc13_,_loc4_,_loc7_);
               _loc13_.total = _loc13_.mArr.length;
               if(_loc21_.properties.hasOwnProperty("unlimit"))
               {
                  _loc13_.mArrClone = _loc13_.mArr.concat();
               }
               _loc13_.lifeTotal = _loc13_.total;
               _births[_loc13_.id] = _loc13_;
               _loc3_ += _loc13_.total;
            }
         }
         for each(_loc6_ in _births)
         {
            if(_loc6_.name == "DungeonActivityBoss")
            {
               _loc22_ = _loc6_;
            }
         }
         _loc9_ = [];
         if(CommonConfig.dungeonActivityMonsterIDs && DungeonActivityProxy.getConfigById(GameFrame.battleModelManager.levelInfo.Config.id) && ActivityManager.getIns().getDataOtherState(ActivityCommon.xiongShouId) != 1)
         {
            _loc9_ = CommonConfig.dungeonActivityMonsterIDs.split(";");
            _loc8_ = [];
            if(_loc9_.length > 0)
            {
               _loc14_ = 0;
               while(_loc14_ < _loc9_.length)
               {
                  _loc23_ = Number(_loc9_[_loc14_]);
                  _loc15_ = BattleModelManager.getIns().HasManByDrop(_loc23_);
                  SimpleTextLog.getIns().log2("掉落中随机怪数量=" + _loc15_,"要随机的怪=" + _loc23_);
                  if(_loc15_ > 0)
                  {
                     _loc17_ = 0;
                     while(_loc17_ < _loc15_)
                     {
                        _loc8_.push(_loc23_);
                        _loc17_++;
                     }
                  }
                  _loc14_++;
               }
            }
            if(_loc8_.length > 0)
            {
               _loc9_.length = 0;
               for each(_loc6_ in _births)
               {
                  if(_loc6_.isNpc == false && _loc6_.includeScreen == true && _loc6_.isBoos == false && !_loc6_.properties.hasOwnProperty("summonBirthId") && !_loc6_.properties.hasOwnProperty("summonBirthldMid"))
                  {
                     _loc9_.push(_loc6_);
                  }
               }
               if(_loc22_)
               {
                  _loc9_.length = 0;
                  _loc22_.mIds = _loc8_.concat();
                  _loc22_.mNums = [];
                  _loc24_ = 0;
                  while(_loc24_ < _loc8_.length)
                  {
                     _loc22_.mNums.push(1);
                     _loc24_++;
                  }
                  _loc22_.total = 0;
                  _loc22_.mArr = [];
                  _loc16_ = 0;
                  while(_loc16_ < _loc22_.mIds.length)
                  {
                     _loc11_ = 0;
                     while(_loc11_ < _loc22_.mNums[_loc16_])
                     {
                        _loc22_.mArr.push(_loc22_.mIds[_loc16_]);
                        _loc11_++;
                     }
                     _loc16_++;
                  }
                  _loc22_.total = _loc22_.mArr.length;
                  _loc22_.lifeTotal = _loc22_.total;
                  _loc22_ = null;
               }
               _loc9_.sortOn("id");
               if(_loc9_.length > 0)
               {
                  _loc9_ = _loc9_.sortOn("x",16);
                  if(_loc9_.length >= 3)
                  {
                     _loc9_ = _loc9_.slice(int(_loc9_.length / 3),_loc9_.length - int(_loc9_.length / 3));
                  }
                  _loc9_ = ArrayUtils.randArray(_loc9_);
                  _loc27_ = 0;
                  while(_loc27_ < _loc8_.length)
                  {
                     _loc25_ = 0;
                     while(_loc25_ < _loc9_.length)
                     {
                        try
                        {
                           _loc28_ = _loc9_[_loc25_];
                           if(!(_loc28_.x < 0 || _loc28_.y < 0 || _loc28_.fixedDirection != 0))
                           {
                              _loc28_.mId2 = _loc8_[_loc27_];
                              SimpleTextLog.getIns().log2("活动怪出生点=" + _loc28_.name);
                              ++_loc28_.lifeTotal;
                              _loc3_++;
                              _loc9_.splice(_loc25_,1);
                              break;
                           }
                        }
                        catch(error:Error)
                        {
                        }
                        _loc25_++;
                     }
                     _loc27_++;
                  }
                  _loc8_.length = 0;
                  _loc9_.length = 0;
               }
            }
         }
         if(_loc22_)
         {
            _loc9_.length = 0;
            _loc22_.mIds = [];
            _loc22_.mNums = [];
            this.removeBirth(_loc22_.id);
            _loc22_ = null;
         }
         GameFrame.battleModelManager.addMonsterTotalNum(_loc3_);
      }
      
      public function buildTriggerFromObjectVo(param1:Vector.<ObjectVO>, param2:Object) : void
      {
         var _loc11_:int = 0;
         var _loc7_:ObjectVO = null;
         var _loc5_:TriggerMonsterVO = null;
         var _loc9_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc10_:Boolean = false;
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         _triggers.length = 0;
         _loc11_ = 0;
         while(_loc11_ < param1.length)
         {
            _loc7_ = param1[_loc11_];
            if(_loc7_.type == "monsterTrigger")
            {
               _loc5_ = new TriggerMonsterVO();
               _loc5_.buildFromObject(_loc7_.cloneToObject());
               _triggers.push(_loc5_);
               if(param2)
               {
                  _loc9_ = _loc5_.points.length - 1;
                  while(_loc9_ >= 0)
                  {
                     _loc4_ = _loc5_.points[_loc9_];
                     _loc8_ = 0;
                     while(_loc8_ < param2.length)
                     {
                        _loc10_ = false;
                        _loc6_ = int(param2[_loc8_].id);
                        if(_loc6_ == _loc4_)
                        {
                           _loc10_ = true;
                           break;
                        }
                        _loc8_++;
                     }
                     if(!_loc10_)
                     {
                        _loc5_.points.splice(_loc9_,1);
                     }
                     _loc9_--;
                  }
               }
               _loc3_ = getMonsterTotalByTrigger(_loc5_);
               GameFrame.battleModelManager.addScreenMonsterTotalNum(_loc5_.screen,_loc3_);
            }
            _loc11_++;
         }
         buidTriggerBody();
      }
      
      private function getMonsterTotalByTrigger(param1:TriggerMonsterVO) : int
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Vector.<MonsterBirthVO> = getBirthVoByTrigger(param1);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ += _loc3_[_loc4_].total;
            _loc4_++;
         }
         return _loc2_;
      }
      
      private function getBirthVoByTrigger(param1:TriggerMonsterVO) : Vector.<MonsterBirthVO>
      {
         var mb:MonsterBirthVO;
         var triggerVO:TriggerMonsterVO = param1;
         var r:Vector.<MonsterBirthVO> = new Vector.<MonsterBirthVO>();
         for each(mb in _births)
         {
            if(triggerVO.points.indexOf(mb.id) > -1)
            {
               r.push(mb);
            }
         }
         r.sort(function(param1:*, param2:*):int
         {
            if(param1.id > param2.id)
            {
               return 1;
            }
            if(param1.id < param2.id)
            {
               return -1;
            }
            return 0;
         });
         return r;
      }
      
      private function buidTriggerBody() : void
      {
         var _loc5_:GameObject = null;
         var _loc1_:Rectangle = null;
         var _loc4_:RigidBody = null;
         var _loc2_:TriggerMonsterControl = null;
         for each(var _loc3_:TriggerMonsterVO in _triggers)
         {
            _loc5_ = new GameObject();
            _loc5_.data = _loc3_;
            _loc5_.name = _loc3_.name;
            _loc1_ = _loc3_.getBodyRec();
            _loc5_.Position = new Vector2D(_loc1_.x,_loc1_.y);
            _loc4_ = new RigidBody("st",_loc5_.Position);
            _loc4_.addBoxCollider(0,0,_loc1_.width,_loc1_.height);
            _loc4_.collisionGroup = 268435456;
            _loc4_.collisionMask = 0;
            _loc4_.setSensor(true,268435456,2 | 0x80);
            _loc4_.updateEnabled = false;
            _loc2_ = new TriggerMonsterControl(_loc3_);
            _loc5_.addComponent(_loc2_);
            _loc5_.addComponent(_loc4_);
            _loc5_.Awake();
            if(_loc3_.properties.hasOwnProperty("active"))
            {
               _loc5_.active = _loc3_.properties.active;
            }
         }
      }
      
      public function getMonsterTotal() : int
      {
         var _loc1_:int = 0;
         for each(var _loc2_:MonsterBirthVO in _births)
         {
            _loc1_ += _loc2_.total;
         }
         return _loc1_;
      }
      
      public function StartCreate(param1:Boolean = true) : void
      {
         var _loc4_:int;
         var _loc3_:Array;
         var _loc2_:MonsterBirthVO;
         var _loc7_:int;
         var _treeLevelId:int = 0;
         try
         {
            _treeLevelId = GameFrame.battleModelManager.levelInfo.Config.id;
         }
         catch(e:Error)
         {
         }
         if(_treeLevelId == 700101 || _treeLevelId == 700201 || _treeLevelId == 700301)
         {
            param1 = false;
         }
         _loc4_ = 0;
         _loc3_ = [];
         for each(_loc2_ in _births)
         {
            if(_loc2_.createAfterPoint == 0 && _loc2_.createAfterPointDeadAll.length == 0)
            {
               if(!param1)
               {
                  _loc7_ = 0;
                  while(true)
                  {
                     if(_loc7_ < this._triggers.length)
                     {
                        if(this._triggers[_loc7_].points.indexOf(_loc2_.id) > -1)
                        {
                           break;
                        }
                        continue;
                     }
                     _loc7_++;
                  }
                  continue;
               }
               _loc3_.push(_loc2_);
            }
         }
         _loc3_.sortOn("id");
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            createMonsterByBirth(_loc3_[_loc4_],true);
            _loc4_++;
         }
      }
      
      public function Trigger(param1:TriggerMonsterVO) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = -1;
         var _loc4_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < param1.points.length)
         {
            _loc2_ = param1.points[_loc6_];
            for each(var _loc3_:MonsterBirthVO in _births)
            {
               if(_loc3_.id == _loc2_ && _loc3_.createAfterPoint == 0 && _loc3_.createAfterPointDeadAll.length == 0)
               {
                  _loc4_.push(_loc3_);
               }
            }
            _loc6_++;
         }
         _loc4_.sortOn("id");
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            createMonsterByBirth(_loc4_[_loc5_],true);
            _loc5_++;
         }
      }
      
      public function Destroy() : void
      {
         _deleted = true;
      }
      
      public function onMonsterDieOnBirth(param1:int) : void
      {
         var _rs:Vector.<MonsterBirthVO>;
         var item:MonsterBirthVO;
         var i:int;
         var item1:MonsterBirthVO;
         var birthId:int = param1;
         if(_deleted)
         {
            clear();
            return;
         }
         _rs = new Vector.<MonsterBirthVO>();
         for each(item in _births)
         {
            if(item.createAfterPoint == 0 && item.createAfterPointDeadAll.length > 0)
            {
               if(checkPointAllDead(item.createAfterPointDeadAll))
               {
                  _rs.push(item);
               }
            }
         }
         _rs.sort(function(param1:*, param2:*):int
         {
            if(param1.id > param2.id)
            {
               return 1;
            }
            if(param1.id < param2.id)
            {
               return -1;
            }
            return 0;
         });
         i = 0;
         while(i < _rs.length)
         {
            item1 = _rs[i];
            if(!item1.hasTriggerByMonsterDie)
            {
               item1.hasTriggerByMonsterDie = true;
               createMonsterByBirth(item1,true);
            }
            i += 1;
         }
         _rs.length = 0;
      }
      
      public function checkPointAllDead(param1:Array) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:MonsterBirthVO = null;
         if(param1.length == 0)
         {
         }
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = getMonsterBirthVo(param1[_loc3_]);
            if(!_loc2_)
            {
               SimpleTextLog.getIns().logErr("找不到出生点" + param1[_loc3_]);
               if(!(BattleModelManager.getIns().levelInfo && BattleLevelParam(BattleModelManager.getIns().levelInfo).isCard))
               {
                  return true;
               }
            }
            else if(_loc2_.includeScreen != false)
            {
               if(_loc2_.getIsAllDead() == false)
               {
                  return false;
               }
            }
            _loc3_++;
         }
         return true;
      }
      
      public function triggerCheck(param1:Vector2D) : void
      {
         var _loc4_:int = 0;
         var _loc2_:TriggerMonsterVO = null;
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _triggers.length)
         {
            _loc2_ = _triggers[_loc4_];
            if(_loc2_.Rect.contains(param1.x,param1.y))
            {
               _loc3_ = 0;
               while(_loc3_ < _loc2_.points.length)
               {
                  createMonsterById(_loc2_.points[_loc3_]);
                  _loc3_++;
               }
               _triggers.splice(_loc4_,1);
               break;
            }
            _loc4_++;
         }
      }
      
      private function clear() : void
      {
         if(_births)
         {
            for(var _loc1_:String in _births)
            {
               delete _births[_loc1_];
            }
         }
      }
      
      public function removeTrigger(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TriggerMonsterVO = null;
         _loc3_ = 0;
         while(_loc3_ < _triggers.length)
         {
            _loc2_ = _triggers[_loc3_];
            if(_loc2_.name == param1)
            {
               _triggers.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
      }
      
      public function removeBirth(param1:int) : void
      {
         delete _births[param1];
      }
      
      public function CreateMonsterByBirth(param1:MonsterBirthVO, param2:Boolean) : void
      {
         this.createMonsterByBirth(param1,true);
      }
      
      private function createMonsterByBirth(param1:MonsterBirthVO, param2:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Number = Number(NaN);
         if(param1.mArr.length > 0)
         {
            _loc4_ = param1.mArr.shift();
            if(param2)
            {
               _loc3_ = param1.interval + param1.delayTime;
               if(_loc3_ > 0)
               {
                  GameFrame.juggler.delayCall(send,_loc3_,param1,_loc4_);
               }
               else
               {
                  send(param1,_loc4_);
               }
            }
            else if(param1.interval > 0)
            {
               GameFrame.juggler.delayCall(send,param1.interval,param1,_loc4_);
            }
            else
            {
               send(param1,_loc4_);
            }
         }
      }
      
      private function createMonsterById(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:MonsterBirthVO = getMonsterBirthVo(param1);
         if(_loc2_.mArr.length > 0)
         {
            _loc3_ = _loc2_.mArr.shift();
            GameFrame.juggler.delayCall(send,_loc2_.interval,_loc2_,_loc3_);
         }
      }
      
      public function getMonsterBirthAllDead(param1:int) : Boolean
      {
         for each(var _loc2_:MonsterBirthVO in this._births)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_.getIsAllDead();
            }
         }
         return false;
      }
      
      public function getMonsterBirthVo(param1:int) : MonsterBirthVO
      {
         for each(var _loc2_:MonsterBirthVO in this._births)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function onBirthCreateComplete(param1:int) : void
      {
         var _rs:Vector.<MonsterBirthVO>;
         var item:MonsterBirthVO;
         var i:int;
         var item1:MonsterBirthVO;
         var birthId:int = param1;
         if(_deleted)
         {
            clear();
            return;
         }
         _rs = new Vector.<MonsterBirthVO>();
         for each(item in _births)
         {
            if(item.createAfterPoint == birthId && item.createAfterPointDeadAll.length == 0)
            {
               _rs.push(item);
            }
         }
         _rs.sort(function(param1:*, param2:*):int
         {
            if(param1.id > param2.id)
            {
               return 1;
            }
            if(param1.id < param2.id)
            {
               return -1;
            }
            return 0;
         });
         i = 0;
         while(i < _rs.length)
         {
            item1 = _rs[i];
            createMonsterByBirth(item1,true);
            i += 1;
         }
         _rs.length = 0;
      }
      
      private function send(param1:MonsterBirthVO, param2:int) : void
      {
         var _loc4_:Boolean = false;
         if(_deleted)
         {
            clear();
            return;
         }
         if(param1.properties)
         {
            _loc4_ = false;
            if(param1.properties.hasOwnProperty("deleteByShowStageClear"))
            {
               _loc4_ = true;
            }
            if(_loc4_)
            {
               if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isWin)
               {
                  return;
               }
            }
         }
         --param1.total;
         if(param1.total == 0)
         {
            onBirthCreateComplete(param1.id);
            if(param1.mArrClone)
            {
               param1.total = param1.mArrClone.length;
               param1.mArr = param1.mArrClone.concat();
            }
         }
         else
         {
            createMonsterByBirth(param1,false);
         }
         var _loc3_:* = 0;
         var _loc5_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < param1.mIds.length)
         {
            if(param1.mIds[_loc5_] == param2)
            {
               _loc3_ = _loc5_;
               break;
            }
            _loc5_++;
         }
         _loc3_ = int(param1.mCreate[_loc5_]);
         _funcs["createMonster"].call(null,{
            "m":param1,
            "mId":param2,
            "mCreate":_loc3_
         });
         if(param1.total == 0)
         {
            if(isNaN(param1.mId2) == false)
            {
               _funcs["createMonster"].call(null,{
                  "m":param1,
                  "mId":param1.mId2,
                  "mCreate":_loc3_
               });
               param1.mId2 = NaN;
            }
         }
      }
      
      public function Debug(param1:Stage) : void
      {
         var _loc2_:Shape = null;
         for each(var _loc3_:TriggerMonsterVO in this._triggers)
         {
            _loc2_ = new Shape();
            _loc2_.graphics.lineStyle(1,13421772);
            _loc2_.graphics.drawRect(_loc3_.x,_loc3_.y,_loc3_.width,_loc3_.height);
            _loc2_.graphics.endFill();
            param1.addChild(_loc2_);
         }
      }
      
      public function addManData(param1:ObjectVO) : void
      {
         _manData[param1.properties.CreateByManCreater] = param1;
      }
      
      public function getManData(param1:int) : ObjectVO
      {
         return _manData[param1];
      }
      
      public function onMonsterDie(param1:GameObject) : void
      {
         var _loc4_:int = 0;
         var _loc3_:MonsterBirthVO = null;
         var _loc2_:Array = [];
         for each(_loc3_ in _births)
         {
            if(_loc3_.getIsAllDead() && _loc3_.hasSendAllDead == false)
            {
               _loc2_.push(_loc3_);
            }
         }
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            _loc3_.hasSendAllDead = true;
            _funcs["monsterDead"].call(null,param1);
            onMonsterDieOnBirth(_loc3_.id);
            _loc4_++;
         }
      }
      
      private function deltecreateAfterPointDeadAll(param1:int) : void
      {
         var _loc2_:int = 0;
         for each(var _loc3_:MonsterBirthVO in _births)
         {
            _loc2_ = _loc3_.createAfterPointDeadAll.indexOf(param1);
            if(_loc2_ > -1)
            {
               _loc3_.createAfterPointDeadAll.splice(_loc2_,1);
            }
         }
      }
      
      public function Create(param1:UserVOBase, param2:Number, param3:Number, param4:Number, param5:int, param6:int, param7:int, param8:String, param9:int, param10:Class, param11:Boolean, param12:String = "m1", param13:int = 0, param14:SkillParam = null, param15:Object = null, param16:int = 0, param17:Boolean = false, param18:Boolean = true, param19:Boolean = false, param20:ObjectVO = null) : GameObject
      {
         var _loc24_:ObjectVO = new ObjectVO();
         var _loc21_:Dictionary = new Dictionary();
         _loc24_.properties = _loc21_;
         _loc24_.x = param2;
         _loc24_.y = param3;
         _loc24_.width = 2;
         _loc24_.height = 2;
         _loc24_.name = param12;
         _loc24_.type = "ObjectVo";
         _loc24_.createAtInit = true;
         _loc24_.rotation = 0;
         _loc21_.active = true;
         _loc21_.body = true;
         _loc21_.bodyType = "dy";
         if(param9 == 31)
         {
            _loc21_.dres = param5;
         }
         else if(param9 == 11)
         {
            _loc21_.bres = param5;
         }
         else if(param9 == 12 || param9 == 120)
         {
            _loc21_.dres12 = param5;
         }
         _loc21_.manId = param5;
         _loc21_.direction = param4;
         _loc21_.tag = param8;
         _loc21_["zSort"] = param13;
         _loc21_["collisionGroup"] = param6;
         _loc21_["sensorGroup"] = param6;
         _loc21_["allowRotation"] = false;
         _loc21_["campId"] = param7;
         _loc21_["fixedDirection"] = param16;
         _loc21_.isUnionBoss = param17;
         _loc21_.isWorldBoss = param19;
         _loc21_["loadAllAsset"] = 1;
         if(param20)
         {
            _loc21_["noZsort"] = param20.properties["noZsort"] == true;
            _loc21_.loadAllAsset = param20.properties.loadAllAsset;
            _loc21_.screen = param20.properties.screen;
            if(param20.properties.hasOwnProperty("hideNoScreen"))
            {
               _loc21_.hideNoScreen = param20.properties.hideNoScreen;
            }
            if(param20.properties.hasOwnProperty("p2HpMaxRatio"))
            {
               _loc21_.p2HpMaxRatio = param20.properties.p2HpMaxRatio;
            }
         }
         if(param20)
         {
            _loc21_["isLhBoss"] = param20.properties.isLhBoss;
            _loc21_["monster"] = param20.properties.monster;
         }
         _loc24_.properties = _loc21_;
         if(!param11)
         {
            _loc21_["aiId"] = 0;
         }
         if(param14 && param14.summonAIid > 0)
         {
            _loc21_["aiId"] = param14.summonAIid;
         }
         if(param8 == "monster")
         {
            GameFrame.battleModelManager.addCurrentMonsterTotalNum(param5,1);
         }
         var _loc22_:* = new param10(_loc24_,param1,param14,param15,param18);
         var _loc23_:GameObject = _loc22_.gameObject;
         _loc22_ = null;
         EventManager.emit("evt_add_man_gameObject",_loc23_);
         return _loc23_;
      }
      
      public function getScreenAllMonsterDead(param1:int) : Boolean
      {
         var _loc4_:int = 0;
         var _loc5_:Vector.<int> = new Vector.<int>();
         for each(var _loc2_:TriggerMonsterVO in _triggers)
         {
            if(_loc2_.screen == param1)
            {
               _loc5_ = _loc5_.concat(_loc2_.points);
            }
         }
         var _loc3_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            _loc3_.push(_loc5_[_loc4_]);
            _loc4_++;
         }
         return checkPointAllDead(_loc3_);
      }
      
      public function getScreenAllNpcDead(param1:int) : Boolean
      {
         var _loc5_:MonsterBirthVO = null;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:Vector.<int> = new Vector.<int>();
         for each(var _loc2_:TriggerMonsterVO in _triggers)
         {
            if(_loc2_.screen == param1)
            {
               _loc7_ = _loc7_.concat(_loc2_.points);
            }
         }
         var _loc4_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc5_ = getMonsterBirthVo(_loc7_[_loc6_]);
            if(_loc5_ && _loc5_.isNpc)
            {
               _loc4_.push(_loc5_);
            }
            _loc6_++;
         }
         var _loc3_:Boolean = true;
         if(_loc4_.length == 0)
         {
            _loc3_ = false;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc4_.length)
         {
            _loc5_ = _loc4_[_loc8_];
            if(_loc5_.getIsAllDead() == false)
            {
               _loc3_ = false;
            }
            else if(_loc5_.properties.hasOwnProperty("isDeadGameOver") && _loc5_.properties.isDeadGameOver == true)
            {
               _loc3_ = true;
               break;
            }
            _loc8_++;
         }
         return _loc3_;
      }
      
      public function getBossDead() : Boolean
      {
         var _loc6_:int = 0;
         var _loc3_:MonsterBirthVO = null;
         var _loc4_:Vector.<int> = new Vector.<int>();
         for each(var _loc2_:TriggerMonsterVO in _triggers)
         {
            _loc4_ = _loc4_.concat(_loc2_.points);
         }
         var _loc1_:Boolean = false;
         var _loc5_:Boolean = true;
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc3_ = getMonsterBirthVo(_loc4_[_loc6_]);
            if(!_loc3_)
            {
               throw new NullError("找不到出生点manCreater=" + _loc4_[_loc6_]);
            }
            if(!(_loc3_.includeScreen == false || _loc3_.isBoos == false))
            {
               if(_loc3_.getIsAllDead())
               {
                  _loc1_ = true;
               }
               else
               {
                  _loc5_ = false;
               }
            }
            _loc6_++;
         }
         return _loc1_ && _loc5_;
      }
      
      public function addEventListeners(param1:String, param2:Function) : void
      {
         _funcs[param1] = param2;
      }
      
      public function buildActivityMonster(param1:Vector.<ObjectVO>) : void
      {
         var _loc2_:ObjectVO = null;
         var _loc7_:int = 0;
         var _loc4_:ObjectVO = null;
         var _loc3_:ObjectVO = null;
         var _loc6_:int = 0;
         if(ActivityManager.getIns().getDataOtherState(ActivityCommon.xiongShouId) == 1)
         {
            return;
         }
         var _loc8_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < param1.length)
         {
            _loc4_ = param1[_loc7_];
            if(!(!_loc4_ || _loc4_.type != "manCreater"))
            {
               if(_loc4_.properties.hasOwnProperty("id"))
               {
                  _loc6_ = int(_loc4_.properties.id);
                  _loc8_ = Math.max(_loc8_,_loc6_);
               }
               if(!_loc3_ && _loc4_.properties && _loc4_.properties.hasOwnProperty("isBoss"))
               {
                  _loc3_ = _loc4_;
               }
            }
            _loc7_++;
         }
         if(_loc3_)
         {
            _loc4_ = _loc3_;
            _loc3_ = null;
            _loc2_ = new ObjectVO();
            _loc2_.createAtInit = _loc4_.createAtInit;
            _loc2_.type = _loc4_.type;
            _loc2_.properties = new Dictionary();
            for(var _loc5_:String in _loc4_.properties)
            {
               _loc2_.properties[_loc5_] = _loc4_.properties[_loc5_];
            }
            _loc2_.properties.createAfterPointDeadAll = _loc4_.properties.id;
            _loc2_.properties.includeScreen = false;
            _loc2_.ellipse = _loc4_.ellipse;
            _loc2_.height = _loc4_.height;
            _loc2_.name = "DungeonActivityBoss";
            _loc2_.layer = _loc4_.layer;
            _loc2_.polygon = _loc4_.polygon;
            _loc2_.width = _loc4_.width;
            _loc2_.rotation = _loc4_.rotation;
            _loc2_.height = _loc4_.height;
            _loc2_.x = _loc4_.x;
            _loc2_.y = _loc4_.y;
            param1.push(_loc2_);
         }
         if(_loc2_)
         {
            _loc2_.properties.id = _loc8_ + 1;
         }
      }
   }
}

