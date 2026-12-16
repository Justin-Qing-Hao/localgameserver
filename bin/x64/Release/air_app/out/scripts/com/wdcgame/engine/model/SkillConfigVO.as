package com.wdcgame.engine.model
{
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.net.vo.AssetVO;
   import com.wdcgame.utils.VoBasic;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.configs.CommonConfig;
   
   public class SkillConfigVO extends VoBasic
   {
      
      public static const protectSkill:String = "protectSkill";
      
      public var resources:Vector.<AssetVO>;
      
      public var id:int;
      
      public var parentSkillId:int;
      
      public var corrSkillid2Summ:int;
      
      public var data:Object;
      
      public var datas:Object;
      
      public var name:String;
      
      public var type:uint;
      
      public var steerMode:int;
      
      public var targetType:int;
      
      public var sort:int;
      
      public var hitRangeType:int;
      
      public var rangeBehind:int;
      
      public var rangeFront:int;
      
      public var subSkillID:Array;
      
      public var hurt:Number;
      
      public var mpHurt:Number;
      
      public var canUseInSKy:Boolean;
      
      public var canUseInGround:Boolean = true;
      
      public var canWalk:Boolean = false;
      
      public var skillDefault:Number;
      
      public var skillDefaultRatio:Number;
      
      public var skillDefault2:Number;
      
      public var skillAdd:Number;
      
      public var skillCountAdd:Array;
      
      public var atkMax:int;
      
      public var atkInterval:Number;
      
      public var followParent:int = 0;
      
      public var shootAssetLink:String;
      
      public var shootStopAssetLink:String;
      
      public var shootFrame:Number;
      
      public var shootSpeed:Number;
      
      public var shootSpeedY:Number;
      
      public var shootTime:Number;
      
      public var slowFrames:Array;
      
      public var summonMonster:int;
      
      public var summonCoord:Point;
      
      public var summonMonsterInherit:int;
      
      public var buffId:Array;
      
      public var myBuff:Array;
      
      public var summonBuff:Array;
      
      public var buffLevInterval:Array;
      
      public var myBuffLevInterval:Array;
      
      public var summonBuffLevInterval:Array;
      
      public var sensor:int;
      
      public var mustShakeFrame:Array;
      
      public var monsterTalkId:Array;
      
      public var talkProbability:Number;
      
      public var consumeXP:int;
      
      public var consumeMP:Vector.<Number>;
      
      public var consumeHP:Vector.<Number>;
      
      public var hitType:int;
      
      public var cd:Vector.<Number>;
      
      public var pkCD:Vector.<Number>;
      
      public var worldBossCD:Vector.<Number>;
      
      public var stiff:Number;
      
      public var x:int;
      
      public var y:int;
      
      public var hitSound:Array;
      
      public var addXP:int;
      
      public var addXPMax:int;
      
      public var sub:SkillConfigVO;
      
      public var subs:Vector.<SkillConfigVO>;
      
      public var parent:SkillConfigVO;
      
      public var level:int = 0;
      
      public var shakeFrame:Array;
      
      public var describe:String = "";
      
      public var describe1:String;
      
      public var targetMove:Point;
      
      public var targetMoveTime:Number;
      
      public var xml:XML;
      
      public var atkRange:Rectangle;
      
      public var scopeUnit:Number;
      
      public var gravity:int;
      
      public var arrowNum:int;
      
      public var arrowAngle:int;
      
      public var arrowDisAngle:int;
      
      public var arrowDisTime:Number;
      
      public var skillToward:int;
      
      public var back:Boolean;
      
      public var rotationByVel:Boolean;
      
      public var shootThrough:int;
      
      public var hurtDelay:Number;
      
      public var hitStartFrame:int;
      
      public var dieSkill:int;
      
      public var heartType:int;
      
      public var protectPoint:int;
      
      public var protectPointB:int;
      
      public var pvpProtectPoint:int;
      
      public var pvpProtectPointB:int;
      
      public var addXPTotal:int = 0;
      
      public var single:int;
      
      public var buffLevel:int;
      
      public var bodyRadius:int;
      
      public var lastReleaseTime:Number;
      
      public var classType:String;
      
      public var mass:Number;
      
      public var damage:Number;
      
      public var control:String;
      
      public var prefabs:String;
      
      public var param:String;
      
      public var toTargetDistance:Number = 300;
      
      public var zSort:int = 0;
      
      public var next:SkillConfigVO;
      
      public var attackedMoveDir:int;
      
      public var skillType:int;
      
      public var upgradeDescribe:String;
      
      public var order:String;
      
      public var resourceId:int;
      
      public var actionName:String;
      
      public var xpType:int;
      
      public var curCd:Number = 0;
      
      public var breakActionNames:Array;
      
      public var breakByActionNames:Array;
      
      public var breakByActionFrameNames:Array;
      
      public var actType:int;
      
      public var releaseAddPowerNum:int;
      
      public var addPowerNum:int;
      
      public var addPowerMax:int;
      
      public var subPowerMax:int;
      
      public var currPowerNum:int;
      
      public var inUsing:Boolean;
      
      public var showInUsing:Boolean;
      
      public var enabled:Boolean = true;
      
      public var hideLvInfo:int = 0;
      
      public var custom:Object;
      
      public var cdRatio:Number;
      
      public var dialogIcon:String;
      
      public var cdper:Number;
      
      public var custom2:Object;
      
      public var containSummoned:Boolean = true;
      
      public var isAoyiSkill:Number;
      
      public var isProtectPointAdd:int;
      
      public var iconId:int;
      
      private var skillBuffLevel:int;
      
      public var ringDefault:Number;
      
      public var ringMaxCount:int;
      
      public var pvpRingDefault:Number;
      
      public var pvpRingMaxCount:int;
      
      public var ringCount:int;
      
      public var pvpDisable:Boolean;
      
      public var pvpProtectPointMax:int;
      
      public var protectPointMax:int;
      
      public var skillAddLevelMax:int;
      
      public var owner:String;
      
      public var isWing:Boolean;
      
      private var cfg:Object;
      
      public var hurtHp:int;
      
      public var addXpBySkillId:int = 0;
      
      public var magicweaponDefault:int;
      
      public var realDamagePercent:Number;
      
      public var realDamageRatio:Number;
      
      public var stiffPriority:int;
      
      public function SkillConfigVO()
      {
         super();
         resources = new Vector.<AssetVO>();
      }
      
      public function GetSkillDefault() : Number
      {
         return this.skillDefault;
      }
      
      public function getRealLevel() : int
      {
         return this.level + this.buffLevel;
      }
      
      public function reInitBeforeAttack() : void
      {
         currPowerNum = 0;
      }
      
      public function updateBuff() : void
      {
      }
      
      override public function buildFromCSV(param1:Array, param2:Array) : void
      {
         super.buildFromCSV(param1,param2);
         if(isNaN(this.scopeUnit))
         {
            this.scopeUnit = 1;
         }
         if(isNaN(this.mass))
         {
            this.mass = 1;
         }
         updateScope();
      }
      
      private function updateScope() : void
      {
         this.atkRange.x *= this.scopeUnit;
         this.atkRange.y *= this.scopeUnit;
         this.atkRange.width *= this.scopeUnit;
         this.atkRange.height *= this.scopeUnit;
      }
      
      public function clone() : SkillConfigVO
      {
         var _loc1_:SkillConfigVO = new SkillConfigVO();
         _loc1_.buildFromObject(this.cloneToObject());
         _loc1_.mustShakeFrame = this.mustShakeFrame;
         _loc1_.shakeFrame = this.shakeFrame;
         _loc1_.subSkillID = this.subSkillID;
         _loc1_.shootAssetLink = this.shootAssetLink;
         _loc1_.skillCountAdd = this.skillCountAdd;
         _loc1_.atkRange = this.atkRange;
         _loc1_.buffId = this.buffId;
         _loc1_.myBuff = this.myBuff;
         _loc1_.summonBuff = this.summonBuff;
         _loc1_.hitSound = _loc1_.hitSound;
         _loc1_.monsterTalkId = this.monsterTalkId;
         _loc1_.targetMove = this.targetMove;
         _loc1_.cdRatio = 0;
         _loc1_.skillDefaultRatio = 0;
         _loc1_.subs = this.subs;
         _loc1_.datas = this.datas;
         return _loc1_;
      }
      
      public function buildParams() : Array
      {
         var _loc5_:int = 0;
         var _loc1_:SkillConfigVO = null;
         var _loc2_:Object = null;
         var _loc4_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < data.s.length)
         {
            _loc1_ = this.clone();
            _loc2_ = data.s[_loc5_];
            for(var _loc3_:String in _loc2_)
            {
               _loc1_[_loc3_] = _loc2_[_loc3_];
            }
            _loc4_.push(_loc1_);
            _loc5_++;
         }
         return _loc4_;
      }
      
      public function getMybuff() : Array
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc1_:Number = NaN;
         var _loc4_:int = this.getRealLevel();
         if(_loc4_ >= CommonConfig.maxSkillLevel)
         {
            _loc4_ = CommonConfig.maxSkillLevel;
         }
         if(myBuff && myBuff.length > 0)
         {
            _loc2_ = [];
            _loc3_ = 0;
            while(_loc3_ < this.myBuff.length)
            {
               if(!myBuffLevInterval)
               {
                  throw new Error("myBuffLevInterval=null,id=" + this.id);
               }
               _loc1_ = this.myBuff[_loc3_] * 100 + int((_loc4_ - 1) / myBuffLevInterval[_loc3_]) + 1;
               if(!BuffManager.getIns().getBuffConfigById(_loc1_))
               {
                  _loc1_ = this.myBuff[_loc3_] * 100 + int(0 / myBuffLevInterval[_loc3_]) + 1;
               }
               _loc2_.push(_loc1_);
               _loc3_++;
            }
         }
         return _loc2_;
      }
      
      public function getOtherBuff() : Array
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc1_:Number = NaN;
         var _loc4_:int = this.getRealLevel();
         if(_loc4_ >= CommonConfig.maxSkillLevel)
         {
            _loc4_ = CommonConfig.maxSkillLevel;
         }
         if(buffId && buffId.length > 0)
         {
            _loc2_ = [];
            _loc3_ = 0;
            while(_loc3_ < this.buffId.length)
            {
               if(!buffLevInterval)
               {
                  throw new Error("buffLevInterval=null,id=" + this.id);
               }
               _loc1_ = this.buffId[_loc3_] * 100 + int((_loc4_ - 1) / buffLevInterval[_loc3_]) + 1;
               if(!BuffManager.getIns().getBuffConfigById(_loc1_))
               {
                  _loc1_ = this.buffId[_loc3_] * 100 + int(0 / buffLevInterval[_loc3_]) + 1;
               }
               _loc2_.push(_loc1_);
               _loc3_++;
            }
         }
         return _loc2_;
      }
      
      public function advanceTime(param1:Number) : void
      {
         curCd -= param1;
         if(curCd < 0)
         {
            curCd = 0;
         }
      }
      
      public function getCDPer() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:int = level;
         if(cd.length < 1)
         {
            cd[0] = 0;
         }
         if(_loc2_ >= cd.length)
         {
            _loc2_ = cd.length - 1;
         }
         if(cd[_loc2_] <= 0)
         {
            return 1;
         }
         var _loc3_:Number = getRealCD(cd[_loc2_]);
         if(_loc3_ <= 0)
         {
            this.cdper = 1;
            return 1;
         }
         if(curCd > _loc3_)
         {
            _loc1_ = curCd / cd[_loc2_];
            curCd = _loc3_ * _loc1_;
         }
         this.cdper = (_loc3_ - curCd) / _loc3_;
         return this.cdper;
      }
      
      public function getRealCD(param1:Number) : Number
      {
         return param1 * (1 + this.cdRatio);
      }
      
      public function addCDTimeByPer(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:int = level;
         if(cd.length < 1)
         {
            cd[0] = 0;
         }
         if(_loc3_ >= cd.length)
         {
            _loc3_ = cd.length - 1;
         }
         _loc2_ = getRealCD(cd[_loc3_]) * param1;
         curCd += _loc2_;
      }
      
      public function getpkCDPer() : Number
      {
         var _loc2_:Number = NaN;
         var _loc3_:int = level;
         if(pkCD.length < 1)
         {
            pkCD[0] = 0;
         }
         if(_loc3_ >= pkCD.length)
         {
            _loc3_ = pkCD.length - 1;
         }
         if(pkCD[_loc3_] <= 0)
         {
            return 1;
         }
         var _loc4_:Number = getRealCD(pkCD[_loc3_]);
         if(_loc4_ <= 0)
         {
            this.cdper = 1;
            return 1;
         }
         if(curCd > _loc4_)
         {
            _loc2_ = curCd / pkCD[_loc3_];
            curCd = _loc4_ * _loc2_;
         }
         var _loc1_:Number = (_loc4_ - curCd) / _loc4_;
         if(_loc1_ < 1)
         {
         }
         this.cdper = _loc1_;
         return _loc1_;
      }
      
      public function getworldBossCDPer() : Number
      {
         var _loc2_:Number = NaN;
         var _loc3_:int = level;
         if(worldBossCD.length < 1)
         {
            worldBossCD[0] = 0;
         }
         if(_loc3_ >= worldBossCD.length)
         {
            _loc3_ = worldBossCD.length - 1;
         }
         if(worldBossCD[_loc3_] <= 0)
         {
            return 1;
         }
         var _loc4_:Number = getRealCD(worldBossCD[_loc3_]);
         if(_loc4_ <= 0)
         {
            this.cdper = 1;
            return 1;
         }
         if(curCd > _loc4_)
         {
            _loc2_ = curCd / worldBossCD[_loc3_];
            curCd = _loc4_ * _loc2_;
         }
         var _loc1_:Number = (_loc4_ - curCd) / _loc4_;
         if(_loc1_ < 1)
         {
         }
         this.cdper = _loc1_;
         return _loc1_;
      }
      
      public function setLevel(param1:int) : void
      {
         var _loc2_:int = 0;
         level = param1;
         if(this.subs && this.subs.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < this.subs.length)
            {
               this.subs[_loc2_].setLevel(param1);
               _loc2_++;
            }
         }
      }
      
      public function getHasClosed(param1:Array) : Boolean
      {
         if(!param1)
         {
            return false;
         }
         return param1.indexOf(String(this.id)) > -1;
      }
      
      override public function toString() : String
      {
         return this.id + this.name;
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         this.cfg = param1;
         super.buildFromObject(param1);
      }
      
      public function getSkillCountAdd() : Number
      {
         var _loc2_:Number = 0;
         var _loc1_:int = this.getRealLevel();
         _loc1_ = Math.min(_loc1_,this.skillCountAdd.length);
         _loc2_ = Number(this.skillCountAdd[_loc1_ - 1]);
         if(isNaN(_loc2_))
         {
            _loc2_ = 0;
         }
         return _loc2_;
      }
   }
}

