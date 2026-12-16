package com.wdcgame.engine.model
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import com.wdcgame.utils.VoBasic;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.CheatVO;
   import models.vo.UserVO;
   
   public class SkillParam extends VoBasic
   {
      
      public static const protectSkill:String = "protectSkill";
      
      public var skillid:Number;
      
      public var id:int;
      
      public var data:Object;
      
      public var name:String;
      
      public var type:uint;
      
      public var sort:int;
      
      public var hitRangeType:int;
      
      public var subSkillID:Array;
      
      public var hurt:Number;
      
      public var attInterval:Number;
      
      public var followParent:Boolean;
      
      public var followParentPostion:Boolean;
      
      public var mirrorAngle:Boolean;
      
      public var hasDamage:Boolean = true;
      
      public var hasHitEffect:Boolean = true;
      
      public var uiAssetLink:String;
      
      public var shootAssetLink:String;
      
      public var shootStopAssetLink:String;
      
      public var shootFrame:Number;
      
      public var shootSpeed:Number;
      
      public var shootSpeedY:Number;
      
      public var onTargetshootSpeedY:Number;
      
      public var onTargetshootSpeedY2:Number;
      
      public var shootTime:Number;
      
      public var slowFrames:Array;
      
      public var summonMonster:int;
      
      public var rotationSpeed:Number;
      
      public var arrowAngleMin:Number;
      
      public var arrowAngleMax:Number;
      
      public var jumpSpeed:Number;
      
      public var speedX:Number;
      
      public var jumpToOffseScreen:Point;
      
      public var onGroundStop:Boolean;
      
      public var summonCoord:Rectangle;
      
      public var summonScalex:int;
      
      public var summonCoordType:int;
      
      public var summonSurvivalTime:Number;
      
      public var summonDeadWay_Idle:Number;
      
      public var summonDeadWay_AttackAfter:Boolean;
      
      public var summonDeadWay_ParentDead:Boolean;
      
      public var summonExistCount:int = 0;
      
      public var summonToAttack:String;
      
      public var summonInheritPropertyPer:Number;
      
      public var summonInheritProperty_hpPer:Number;
      
      public var summonInheritProperty:Boolean;
      
      public var summonInheritProperty_hp:Boolean;
      
      public var summonInheritProperty_obj:Object;
      
      public var summonInheritPlayerLv:Boolean;
      
      public var hatre:Number;
      
      public var hurtAfterParHurtRatio:Number;
      
      public var summonScaleXFaceMid:int;
      
      public var buffId:Array;
      
      public var BuffID_Old:Array;
      
      public var myBuff:Array;
      
      public var MyBuff_Old:Array;
      
      public var summonBuff:Array;
      
      public var summonBuff_old:Array;
      
      public var buffLevInterval:Array;
      
      public var myBuffLevInterval:Array;
      
      public var summonBuffLevInterval:Array;
      
      public var sensor:Boolean = true;
      
      public var mustShakeFrame:Array;
      
      public var monsterTalkId:Array;
      
      public var talkProbability:Number;
      
      public var consumeXP:int;
      
      public var consumeMP:Array;
      
      public var resourceId:int;
      
      public var cd:Number;
      
      public var stiff:Number;
      
      public var pvpStiff:Number;
      
      public var mustStiff:Boolean;
      
      public var x:int;
      
      public var y:int;
      
      public var hitSound:Array;
      
      public var addXP:int;
      
      public var parent:SkillParam;
      
      public var level:int = 1;
      
      public var nowCD:int;
      
      public var shakeFrame:Array;
      
      public var shakeOnHit:Boolean;
      
      public var description:String = "";
      
      public var targetMove:Point;
      
      public var targetMoveTime:Number;
      
      public var targetMoveNoClearY:Boolean;
      
      public var targetMoveUseSpeed:Boolean;
      
      public var xml:XML;
      
      public var skillScope:Rectangle;
      
      public var scopeUnit:Number;
      
      public var gravity:int;
      
      public var arrowNum:int;
      
      public var arrowAngle:int;
      
      public var arrowAngleRndRange:Array;
      
      public var arrowDisAngle:int;
      
      public var arrowOffsetX:int;
      
      public var arrowDisTime:Number;
      
      public var useParentPos:Boolean;
      
      public var useParentPosXY:Boolean;
      
      public var skillToward:int;
      
      public var back:Boolean;
      
      public var rotationByVel:Boolean;
      
      public var rotationMirror:Boolean;
      
      public var shootThrough:int;
      
      public var delayDestroy:Number;
      
      public var hurtDelay:Number;
      
      public var hitStartFrame:int;
      
      public var dieSkill:int;
      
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
      
      public var isToTarget:Boolean;
      
      public var isToTargetNewest:Boolean;
      
      public var fixedTarget:Boolean;
      
      public var locatePostionType:int = 1;
      
      public var useLocateNewest:Boolean;
      
      public var useLocateFixedPostion:Boolean;
      
      public var locateFixedPostion:Point;
      
      public var useParentNewestDir:Boolean;
      
      public var toTargetDistance:Number = 300;
      
      public var targetPostion:Vector2D;
      
      public var isBackTomeOnTimeUp:Boolean;
      
      public var backTomeSpeed:Number;
      
      public var backTomeTime:Number;
      
      public var loopNum:int;
      
      public var parentCanCatch:Boolean;
      
      public var isBackTomeOnHit:Boolean;
      
      public var backTomeOffse:Point;
      
      public var zSort:int = 0;
      
      public var attackedNext:Boolean;
      
      public var next:SkillParam;
      
      public var attackedNext2:Boolean;
      
      public var next2:SkillParam;
      
      public var skillConfigToSecret:SkillConfigVO;
      
      public var skillConfig:SkillConfigVO;
      
      public var scaleX:Number = 1;
      
      public var scaleY:Number = 1;
      
      public var rotation:Number = 0;
      
      public var attDir:int;
      
      public var attPos:Vector2D;
      
      public var attSkillPos:Vector2D;
      
      public var setBody:Boolean;
      
      public var bodyType:String;
      
      public var collisionGroup:Number;
      
      public var collisionMask:Number;
      
      public var material0:Boolean;
      
      public var shield:Boolean;
      
      public var bullet:Boolean;
      
      public var bullet2:Boolean;
      
      public var bullet3:Boolean;
      
      public var bullet4:Boolean;
      
      public var bullet5:Boolean;
      
      public var attackedBuffTo1Ids:Array;
      
      public var buffTo11Ids:Array;
      
      public var buffTo1Ids:Array;
      
      public var buffTo2Ids:Array;
      
      public var buffTo2LevInterval:Array;
      
      public var buffTo1LevInterval:Array;
      
      public var buffToMids:Array;
      
      public var buffToMidRand:Array;
      
      public var buffToMid:Number;
      
      public var replaceRule:int;
      
      public var linkParentState:Boolean = true;
      
      private var _data:Object;
      
      public var attackedMoveDir:int;
      
      public var addBuff81:int;
      
      public var addBuff76:int;
      
      public var addBuff761:int;
      
      public var attackedNumShare:Boolean;
      
      public var attackedNumShareParent:Boolean;
      
      public var attackedNumShareGroup:int = 0;
      
      public var atkMax:int;
      
      public var atkInterval:Number;
      
      public var arrowCenterDistance:Number;
      
      public var useParentDirection:Boolean;
      
      public var autoRotationDir:int;
      
      public var removeExit:Boolean = true;
      
      public var removeEnter:Boolean = true;
      
      public var summonWuDi:Boolean;
      
      public var attackedSwitchAction:String;
      
      public var attackedSwitchDelay:Number;
      
      public var attackedSwitchProbability:Number;
      
      public var attackedSwitchActions:Array;
      
      public var hitWallSwitchAction:String;
      
      public var hitWallSwitchDelay:Number;
      
      public var hitWallTurnDirection:Boolean;
      
      public var summonAIid:int;
      
      public var summonSkillLevel:int;
      
      public var attackCenterOffset:Point;
      
      public var lockDirection:int = 0;
      
      public var lockAttDirection:int = 0;
      
      public var otherdata:Object;
      
      public var isSummonItem:Boolean;
      
      public var summonMaster:UserVOBase;
      
      public var scaleTo:Number = 1;
      
      public var useTargetDirection:Boolean;
      
      public var useTargetOffset:Boolean;
      
      public var useTargetOffsetLimitScreen:Boolean;
      
      public var attackedStopMove:Number = -1;
      
      public var toTargetPoint:Point;
      
      public var toTargetPoints:String;
      
      public var toTargetSummonRec:Boolean;
      
      public var rotationBySelfSpeed:Number;
      
      public var rotationBySelfSpeedDifferDir:Boolean;
      
      public var attackedNextSkillId:Number;
      
      public var targetOffset:Point;
      
      public var useSeparateSpeed:Boolean;
      
      public var lastHurtGameObject:GameObject;
      
      public var attDirUsePar:Boolean;
      
      public var attDirUsePlayerX:Boolean;
      
      public var playerDirectionX:int;
      
      public var campId:int = -1;
      
      public var currentStateID:Number;
      
      public var ringNum:int = 0;
      
      public var ringNum2:int = 0;
      
      public var hitCalNum:int = 0;
      
      public var xuanFengNum:int = 0;
      
      public var xuanFengNum2:Object = {};
      
      public var useAttFaceToHurt:Boolean = false;
      
      public var fixedDirection:int;
      
      public var arrowCenterDistanceX:int;
      
      public var arrowCenterDistanceY:int;
      
      public var turnDirectionByTarget:Boolean;
      
      public var turnDirectionByTargetUseMePos:Boolean;
      
      public var adjustSpeed:Boolean;
      
      public var noAddTargetSpeed:Boolean;
      
      public var buffTo1RandCount:int;
      
      public var buffTo2RandCount:int;
      
      public var adjustSpeedTarget:Vector2D;
      
      public var onHurtBackToBirth:Number;
      
      public var myBuffToAll:Boolean;
      
      public var targetTrans:Rectangle;
      
      public var targetTransType:int;
      
      public var pUserVo:UserVO;
      
      public var updateManPosBySkill:Boolean;
      
      public var turnDirectionByLocalPos:Boolean;
      
      public var turnDirectionByRange:Boolean;
      
      public var directionByRange:Vector.<Rectangle>;
      
      public var addSkillXY:Boolean;
      
      public var addSkillX:Boolean;
      
      public var noEffectWuDi:Boolean;
      
      public var maxDistance:Number;
      
      public var collideGround:Boolean;
      
      public var collision2d:Collision2D;
      
      public var summonCoordTemp:Vector.<Rectangle>;
      
      public var summonCoordScalexs:Vector.<int>;
      
      public var useDefaultAngle:Boolean;
      
      public var defaultAngle:Number;
      
      public var limitXDistanceChangeX:Number;
      
      public var waveHeight:Number;
      
      public var changeTargetWhenDead:Boolean;
      
      public var selectMonsters:Array;
      
      public var noTargetLocateParent:Boolean;
      
      public var ringRatio:Number;
      
      public var hitBody:Boolean;
      
      public var hitBodyRadius:int;
      
      public var setVel:Point;
      
      public var takeSecretSkills:Array;
      
      public var scaleByADKey:Boolean;
      
      public var addBuff83:int;
      
      public var addBuff84:int;
      
      public var addBuff85:int;
      
      public var noSleep:Boolean;
      
      public var gameobjectId:Number;
      
      public var isFixedSpeed:Boolean;
      
      public var immDestroy:Boolean;
      
      public var noRestProtectTime:Boolean;
      
      public var noDamageNoHurtTime:Boolean;
      
      public var notTriggerFangsan152:Boolean;
      
      public var pvpMyBuff:Array;
      
      public var pvpMyBuffLevInterval:Array;
      
      public var pvpSummonSurvivalTime:Number;
      
      public var shootStopCheckAc:String;
      
      public var throwUseShootSpeedX:Number;
      
      public var shootCompleteStatyTime:Number;
      
      public var yyxp2Param:Object;
      
      private var _realDamagePercent:Number;
      
      public var noCheckRing:Boolean;
      
      public function SkillParam()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:String = null;
         var _loc3_:Array = null;
         _loc7_ = 0;
         if(isNaN(param1.scaleX))
         {
            param1.scaleX = 1;
         }
         if(isNaN(param1.scaleY))
         {
            param1.scaleY = 1;
         }
         this.hasDamage = this.hasHitEffect = this.removeEnter = this.removeExit = true;
         super.buildFromObject(param1);
         if(param1.next)
         {
            this.next = new SkillParam();
            this.next.skillConfig = this.skillConfig;
            this.next.buildFromObject(param1.next);
            if(this.next.skillid > 0 && this.skillConfig.subs)
            {
               _loc5_ = 0;
               while(_loc5_ < this.skillConfig.subs.length)
               {
                  if(this.skillConfig.subs[_loc5_].id == this.next.skillid)
                  {
                     this.skillConfig.subs[_loc5_].level = this.skillConfig.level;
                     this.skillConfig.subs[_loc5_].buffLevel = this.skillConfig.buffLevel;
                     this.skillConfig.subs[_loc5_].skillDefaultRatio = this.skillConfig.skillDefaultRatio;
                     this.next.skillConfig = this.skillConfig.subs[_loc5_];
                     this.next.buildFromObject(param1.next);
                     break;
                  }
                  _loc5_++;
               }
            }
         }
         if(param1.next2)
         {
            this.next2 = new SkillParam();
            this.next2.skillConfig = this.skillConfig;
            this.next2.buildFromObject(param1.next2);
         }
         if(type == 9)
         {
            this.summonMonster = param1.mid;
         }
         for(var _loc6_:String in this.thisOb)
         {
            if(_loc6_ != "attackedSwitchProbability")
            {
               if(typeof this[_loc6_] == "number")
               {
                  if(isNaN(this[_loc6_]))
                  {
                     this[_loc6_] = 0;
                     if(_loc6_ == "backTomeSpeed" || _loc6_ == "summonInheritPropertyPer" || _loc6_ == "backTomeTime")
                     {
                        this[_loc6_] = NaN;
                     }
                  }
               }
            }
         }
         this.ringRatio = NaN;
         if(isNaN(this.shootSpeed))
         {
            this.shootSpeed = 0;
         }
         if(!this.targetMove)
         {
            this.targetMove = this.skillConfig.targetMove;
         }
         this.attackedMoveDir = this.skillConfig.attackedMoveDir;
         if(param1.hasOwnProperty("attackedMoveDir"))
         {
            if(param1.attackedMoveDir != 0)
            {
               this.attackedMoveDir = param1.attackedMoveDir;
            }
         }
         this.stiff = this.skillConfig.stiff;
         if(param1.hasOwnProperty("stiff"))
         {
            this.stiff = param1.stiff;
         }
         this.atkMax = this.skillConfig.atkMax;
         if(param1.hasOwnProperty("atkMax"))
         {
            this.atkMax = param1.atkMax;
         }
         this.atkInterval = this.skillConfig.atkInterval;
         if(param1.hasOwnProperty("atkInterval"))
         {
            this.atkInterval = param1.atkInterval;
         }
         this.summonExistCount = 0;
         if(param1.hasOwnProperty("summonExistCount"))
         {
            this.summonExistCount = param1.summonExistCount;
         }
         this.collideGround = true;
         if(param1.hasOwnProperty("collideGround"))
         {
            this.collideGround = param1.collideGround;
         }
         if(param1.hasOwnProperty("arrowAngleRndRange") && this.arrowAngleRndRange != null)
         {
            _loc7_ = 0;
            while(_loc7_ < this.arrowAngleRndRange.length)
            {
               if(isNaN(this.arrowAngleRndRange[_loc7_]))
               {
                  this.arrowAngleRndRange[_loc7_] = 0;
               }
               _loc7_++;
            }
            if(this.arrowAngleRndRange.length < 2)
            {
               this.arrowAngleRndRange[1] = this.arrowAngleRndRange[0];
            }
            _loc4_ = int(this.arrowAngleRndRange[1]) - int(this.arrowAngleRndRange[0]);
            _loc4_ = _loc4_ * GameFrame.battleModelManager.getRandom("arrowAngleRndRange");
            this.arrowAngle = int(this.arrowAngleRndRange[0]) + _loc4_;
         }
         if(param1.turnDirectionByRange && param1.hasOwnProperty("directionByRange"))
         {
            this.directionByRange = new Vector.<Rectangle>();
            _loc2_ = param1.directionByRange;
            _loc3_ = _loc2_.split("|");
            _loc7_ = 0;
            while(_loc7_ < _loc3_.length)
            {
               if(_loc3_ == "")
               {
                  this.directionByRange.push(null);
               }
               else
               {
                  this.directionByRange.push(MathUtils.fromStringToRectange(_loc3_[_loc7_]));
               }
               _loc7_++;
            }
         }
         _data = param1;
         data = param1;
      }
      
      public function CalSummonPos() : void
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         _loc6_ = 0;
         var _loc2_:Number = NaN;
         this.summonCoordTemp = new Vector.<Rectangle>();
         var _loc4_:Array = [1];
         var _loc5_:Array = [1];
         var _loc1_:String = _data.summonCoord;
         var _loc3_:Array = _loc1_.split("|");
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            summonCoordTemp.push(MathUtils.fromStringToRectange(_loc3_[_loc7_]));
            _loc7_++;
         }
         this.summonCoord = summonCoordTemp[0];
         _loc1_ = _data.scaleXs;
         if(_loc1_)
         {
            _loc3_ = _loc1_.split("|");
            _loc4_ = [];
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               _loc4_.push(_loc3_[_loc6_]);
               _loc6_++;
            }
            if(this.type == 11)
            {
               this.scaleX = _loc4_[0];
            }
         }
         _loc1_ = _data.summonCoordScalexs;
         this.summonCoordScalexs = new Vector.<int>();
         if(_loc1_)
         {
            _loc3_ = _loc1_.split("|");
            _loc5_ = [];
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               _loc5_.push(_loc3_[_loc6_]);
               this.summonCoordScalexs.push(int(_loc3_[_loc6_]));
               _loc6_++;
            }
         }
         if(summonCoordType == 4 || summonCoordType == 8 || summonCoordType == 101 || summonCoordType == 25)
         {
            _loc2_ = GameFrame.battleModelManager.getRandom("skillParam1");
            this.summonCoord = summonCoordTemp[int(_loc2_ * summonCoordTemp.length)];
            if(_loc5_.length == summonCoordTemp.length)
            {
               this.scaleX = _loc5_[int(_loc2_ * _loc5_.length)];
            }
            if(this.type == 11)
            {
               this.scaleX = _loc4_[int(_loc2_ * _loc4_.length)];
            }
         }
         _data;
      }
      
      public function CaltargetTrans() : void
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:Number = NaN;
         var _loc5_:Vector.<Rectangle> = new Vector.<Rectangle>();
         var _loc4_:Array = [1];
         var _loc1_:String = _data.targetTrans;
         var _loc3_:Array = _loc1_.split("|");
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc5_.push(MathUtils.fromStringToRectange(_loc3_[_loc7_]));
            _loc7_++;
         }
         this.targetTrans = _loc5_[0];
         _loc1_ = _data.scaleXs;
         if(_loc1_)
         {
            _loc3_ = _loc1_.split("|");
            _loc4_ = [];
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               _loc4_.push(_loc3_[_loc6_]);
               _loc6_++;
            }
         }
         if(summonCoordType == 4 || summonCoordType == 8 || summonCoordType == 101 || summonCoordType == 25)
         {
            _loc2_ = GameFrame.battleModelManager.getRandom("skillParam1");
            this.targetTrans = _loc5_[int(_loc2_ * _loc5_.length)];
         }
         _data;
      }
      
      public function getCheatValue(param1:String) : Number
      {
         var _loc5_:int = 0;
         var _loc3_:CheatVO = null;
         var _loc2_:Number = NaN;
         var _loc4_:Number = 0;
         if(this.takeSecretSkills && this.takeSecretSkills.length > 0)
         {
            _loc5_ = 0;
            while(_loc5_ < takeSecretSkills.length)
            {
               _loc3_ = takeSecretSkills[_loc5_];
               _loc2_ = Number(_loc3_.attrs[param1]);
               if(isNaN(_loc2_))
               {
                  _loc2_ = 0;
               }
               _loc4_ += _loc2_;
               _loc5_++;
            }
         }
         return _loc4_;
      }
      
      public function addRealDamagePercent(param1:Number) : void
      {
         if(isNaN(_realDamagePercent))
         {
            _realDamagePercent = 0;
         }
         _realDamagePercent += param1;
      }
      
      public function getRealDamagePercent() : Number
      {
         var _loc1_:Number = this.skillConfig.realDamagePercent;
         if(!isNaN(_loc1_))
         {
            if(!isNaN(_realDamagePercent))
            {
               _loc1_ += _realDamagePercent;
            }
         }
         if(!SimpleTextLog.Close)
         {
            SimpleTextLog.getIns().log2("==============getRealDamagePercent");
            SimpleTextLog.getIns().log2("this.skillConfig.realDamagePercent=" + this.skillConfig.realDamagePercent,"_realDamagePercent=" + _realDamagePercent,this.skillConfig.id,this.skillConfig.name);
         }
         return _loc1_;
      }
      
      public function getSkillCountAdd() : Number
      {
         return this.skillConfig.getSkillCountAdd();
      }
   }
}

