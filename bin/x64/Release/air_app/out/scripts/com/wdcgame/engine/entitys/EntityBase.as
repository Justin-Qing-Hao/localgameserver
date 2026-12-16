package com.wdcgame.engine.entitys
{
   import com.wdcgame.display.components.BuffEffectEntity;
   import com.wdcgame.engine.actions.man.IBuff;
   import com.wdcgame.engine.ai.actions.AIBasic;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.animation.DelayedCall;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.DamageInfoParam;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.steering.CarBase;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import nape.callbacks.InteractionCallback;
   import nape.dynamics.CollisionArbiter;
   import prefabs.scripts.ManEntity;
   
   public class EntityBase extends ComponentBase implements IBuff, IAIUnit, IEntity
   {
      
      private var _velocity:Vector2D = new Vector2D();
      
      private var _maxSpeed:Number = 200;
      
      protected var _scale:Number = 1;
      
      protected var _userVo:UserVOBase;
      
      private var _zSort:Object;
      
      private var _isHitWall:Boolean;
      
      private var _hitwallDirection:Vector2D;
      
      private var _canAI:Boolean = true;
      
      private var _eventFuncs:Array = [];
      
      private var _infloorTime:Number = 0;
      
      private var buffAddTimes:Object = {};
      
      protected var _isInHpProtect:Boolean;
      
      public function EntityBase()
      {
         super();
      }
      
      public function get scale() : Number
      {
         return this._scale;
      }
      
      public function updateBuffVoNoEffect(param1:BuffVO) : void
      {
      }
      
      public function get stiffTimer() : DelayedCall
      {
         return null;
      }
      
      public function get stiffPriority() : int
      {
         return 0;
      }
      
      public function get CanWalk() : Boolean
      {
         return true;
      }
      
      public function get CanSkill() : Boolean
      {
         return true;
      }
      
      public function get GetCanSkillByYunXuan() : Boolean
      {
         return true;
      }
      
      public function get CanAttack() : Boolean
      {
         return true;
      }
      
      public function set userVo(param1:UserVOBase) : void
      {
         _userVo = param1;
      }
      
      public function GotoWalkBackHitWall(param1:Number) : void
      {
      }
      
      public function get inSeek() : Boolean
      {
         return false;
      }
      
      public function set inSeek(param1:Boolean) : void
      {
      }
      
      public function get zSort() : Object
      {
         return _zSort;
      }
      
      public function set zSort(param1:Object) : void
      {
         _zSort = param1;
      }
      
      public function get userVo() : UserVOBase
      {
         return _userVo;
      }
      
      public function get Id() : Number
      {
         return this.gameObject.Id;
      }
      
      public function ReleaseBuff(param1:SkillParam, param2:EntityBase) : void
      {
      }
      
      public function ReleaseBuffToSelf(param1:SkillParam) : void
      {
      }
      
      public function addBuffVo(param1:BuffVO) : void
      {
         var _loc2_:BuffEffectEntity = null;
         SimpleTextLog.getIns().log2("addBuffVo",param1.config.id,param1.config.name,this.userVo.name,"this.userVo.campId=" + this.userVo.campId,"b.config.resourceId=" + param1.config.resourceId);
         if(param1.config.resourceId > 0)
         {
            _loc2_ = new BuffEffectEntity(param1,false);
            if(param1.config.orderDisplay == 1)
            {
               this.gameObject.Display.addChild(_loc2_);
            }
            else if(param1.config.orderDisplay == -1)
            {
               this.gameObject.Display.addChildAt(_loc2_,0);
            }
            if(this.userVo && this.userVo.configVo)
            {
               if(this.userVo.configVo.buffOffset)
               {
               }
               _loc2_.x = this.userVo.configVo.buffOffset.x;
               _loc2_.y = this.userVo.configVo.buffOffset.y;
            }
            param1.AddDisplay(_loc2_);
            this.checksame(param1);
         }
      }
      
      private function checksame(param1:BuffVO) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:Boolean = false;
         var _loc2_:Vector.<BuffVO> = new Vector.<BuffVO>();
         var _loc4_:Vector.<BuffVO> = BuffManager.getIns().getEntityBuffs(param1.receiveEntity);
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            if(param1.config.show1Effect && _loc4_[_loc6_].config.id == param1.config.id)
            {
               _loc2_.push(_loc4_[_loc6_]);
            }
            _loc6_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            if(_loc5_ == 0)
            {
               _loc2_[_loc5_].VisibleDisplay(true);
            }
            else
            {
               _loc2_[_loc5_].VisibleDisplay(false);
            }
            _loc5_++;
         }
      }
      
      public function GotoTelePort(param1:IAIUnit, param2:Object) : void
      {
      }
      
      public function updateBuffVo(param1:BuffVO) : void
      {
      }
      
      public function delBuffVo(param1:BuffVO) : void
      {
         this.checksame(param1);
      }
      
      public function get Velocity() : Vector2D
      {
         return _velocity;
      }
      
      public function set Velocity(param1:Vector2D) : void
      {
         _velocity = param1;
      }
      
      public function get MaxSpeed() : Number
      {
         return _maxSpeed;
      }
      
      public function set MaxSpeed(param1:Number) : void
      {
         _maxSpeed = param1;
      }
      
      public function get CanAI() : Boolean
      {
         return _canAI;
      }
      
      public function get CanSwitchAction() : Boolean
      {
         return true;
      }
      
      public function set CanAI(param1:Boolean) : void
      {
         _canAI = param1;
      }
      
      public function ClearCurrentAI() : void
      {
      }
      
      public function PauseCurrentAI() : void
      {
      }
      
      public function GetAttackRange(param1:String) : Rectangle
      {
         return null;
      }
      
      public function GetAttackRangeLocal(param1:String) : Rectangle
      {
         return null;
      }
      
      public function GetCurrentActionState() : String
      {
         return null;
      }
      
      public function GetCurrentAnimaName() : String
      {
         return null;
      }
      
      public function GetDirection() : Vector2D
      {
         return this.gameObject.Direction;
      }
      
      public function GetDirectionX() : Number
      {
         return this.gameObject.Direction.x;
      }
      
      public function GetDirectionY() : Number
      {
         return this.gameObject.Direction.y;
      }
      
      public function GetNoWalkBack() : Boolean
      {
         return false;
      }
      
      public function GetEnemyManOnView() : Boolean
      {
         return false;
      }
      
      public function GetManInRange(param1:Rectangle, param2:IAIUnit) : Boolean
      {
         return false;
      }
      
      public function GetHatred() : Boolean
      {
         return false;
      }
      
      public function GetHitWall() : Boolean
      {
         return _isHitWall;
      }
      
      public function GetHitWallDirection() : Vector2D
      {
         return _hitwallDirection;
      }
      
      public function GetHurting() : Boolean
      {
         return false;
      }
      
      public function GetInAttackRange(param1:String) : Boolean
      {
         return false;
      }
      
      public function GetIsInAttackIng() : Boolean
      {
         return false;
      }
      
      public function GetNoWaiting() : Boolean
      {
         return false;
      }
      
      public function GetIsInBlockIng() : Object
      {
         return null;
      }
      
      public function GetManInAttackRangeView(param1:String) : Vector.<IAIUnit>
      {
         return null;
      }
      
      public function GetManOnView() : Boolean
      {
         return false;
      }
      
      public function GetPosition() : Vector2D
      {
         return this.gameObject.Position;
      }
      
      public function GetRunSpeed() : Number
      {
         return 0;
      }
      
      public function GetWalkSpeed() : Number
      {
         return 0;
      }
      
      public function GoToAttack(param1:String, param2:Vector.<IAIUnit>) : void
      {
      }
      
      public function GoToDie() : void
      {
      }
      
      public function GoToIdle() : void
      {
      }
      
      public function GoToPlay(param1:String, param2:int) : void
      {
      }
      
      public function GoToWalk() : void
      {
      }
      
      public function GotoAlert() : void
      {
      }
      
      public function GotoPatrol(param1:Number) : void
      {
      }
      
      public function GotoRun() : void
      {
      }
      
      public function GotoRunBack() : void
      {
      }
      
      public function GotoRunByPathNoBack(param1:int) : void
      {
      }
      
      public function GotoFollow(param1:IAIUnit, param2:Object) : void
      {
      }
      
      public function GotoFollowFly(param1:IAIUnit, param2:Object) : void
      {
      }
      
      public function getFollowEntity() : IAIUnit
      {
         return null;
      }
      
      public function GotoSeek(param1:IAIUnit, param2:Object) : void
      {
      }
      
      public function GotoAway(param1:IAIUnit, param2:Object) : void
      {
      }
      
      public function GotoStop(param1:Number) : void
      {
      }
      
      public function GotoWait(param1:Number) : void
      {
      }
      
      public function GotoWalkBack(param1:Number) : void
      {
      }
      
      public function GotoWalkByPathNoBack() : void
      {
      }
      
      public function OnAlertEnterStay(param1:Number) : void
      {
      }
      
      public function OnAlertExitStay() : void
      {
      }
      
      public function RelaseSkill(param1:SkillConfigVO, param2:Vector2D, param3:Vector2D) : void
      {
      }
      
      public function Seek(param1:Vector2D) : void
      {
      }
      
      public function SetDirection(param1:Vector2D) : void
      {
         this.gameObject.SetDirection(param1);
      }
      
      public function SetPosition(param1:Vector2D) : void
      {
      }
      
      public function SetVelocity(param1:Vector2D) : void
      {
         Velocity = param1.clone();
      }
      
      public function get Steer() : CarBase
      {
         return null;
      }
      
      public function StopAI(param1:AIBasic) : void
      {
      }
      
      public function ToAttack(param1:String, param2:String = null) : void
      {
      }
      
      public function ToDie() : void
      {
      }
      
      public function ToIdle() : void
      {
      }
      
      public function ToJump() : void
      {
      }
      
      public function ToPlayAlert() : void
      {
      }
      
      public function ToPlayAttack(param1:String) : void
      {
      }
      
      public function ToPlayIdle() : void
      {
      }
      
      public function ToPlayAppear() : void
      {
      }
      
      public function ToPlayRun() : void
      {
      }
      
      public function ToPlayStop() : void
      {
      }
      
      public function ToPlayWalk() : void
      {
      }
      
      public function ToRun() : void
      {
      }
      
      public function ToWalk(param1:Vector2D) : void
      {
      }
      
      public function getAtkPointV() : Vector2D
      {
         return null;
      }
      
      public function getHitPointV() : Vector2D
      {
         return null;
      }
      
      public function getType() : String
      {
         return null;
      }
      
      override public function OnCollisionEnter(param1:Collision2D) : void
      {
         var _loc4_:ManEntity = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         super.OnCollisionEnter(param1);
         var _loc2_:Boolean = param1.otherGameObject.tags.indexOf("wall") > -1 || param1.otherGameObject.tags.indexOf("walkBack") > -1 || param1.otherGameObject.tags.indexOf("edgeRole") > -1;
         if(param1.otherGameObject)
         {
            _loc4_ = this as ManEntity;
            if(_loc4_)
            {
               if(_loc4_.manConfig && (_loc4_.manConfig.id == 2032 || _loc4_.manConfig.id == 1700202))
               {
                  _loc2_ = param1.otherGameObject.tags.indexOf("wall") > -1 || param1.otherGameObject.tags.indexOf("walkBack");
               }
            }
            if(_loc2_)
            {
               if(param1.normal)
               {
                  _loc5_ = param1.normal.x * 10;
                  _loc3_ = param1.normal.y * 10;
                  if(param1.normal.x != 0 && param1.normal.y == 0)
                  {
                     _hitwallDirection = Vector2D.weak(param1.normal.x,param1.normal.y);
                     _isHitWall = true;
                  }
                  else if(_loc5_ != 0 && _loc3_ == 0)
                  {
                     _hitwallDirection = Vector2D.weak(param1.normal.x,param1.normal.y);
                     _isHitWall = true;
                  }
               }
            }
         }
      }
      
      override public function OnCollisionOnGoing(param1:Collision2D) : void
      {
         var _loc4_:Boolean = false;
         var _loc6_:InteractionCallback = null;
         var _loc5_:CollisionArbiter = null;
         var _loc3_:Boolean = false;
         var _loc2_:Vector2D = null;
         super.OnCollisionOnGoing(param1);
         if(param1.gameObject && param1.otherGameObject)
         {
            _loc4_ = false;
            if(param1.gameObject.tags.indexOf("player") > -1 && param1.otherGameObject.tags.indexOf("rope") > -1)
            {
               _loc6_ = param1.interactionCallback as InteractionCallback;
               if(_loc6_ && _loc6_.arbiters && _loc6_.arbiters.length > 1)
               {
                  _loc5_ = _loc6_.arbiters.at(0) as CollisionArbiter;
                  _loc3_ = _loc5_.contacts.at(0).fresh;
                  if(!_loc3_)
                  {
                     _loc4_ = true;
                     if(this._infloorTime < 4)
                     {
                        this._infloorTime += 0.03;
                     }
                     else if(this._infloorTime < 100)
                     {
                        this._infloorTime = 100;
                        _loc2_ = new Vector2D(this.gameObject.Position.x,param1.otherBody.body.bounds.y - 60);
                        this.onManInFloorReset(_loc2_);
                        this._infloorTime = 0;
                     }
                  }
               }
            }
         }
      }
      
      protected function onManInFloorReset(param1:Vector2D) : void
      {
      }
      
      override public function OnCollisionExit(param1:Collision2D) : void
      {
         super.OnCollisionExit(param1);
         if(param1.otherGameObject && param1.otherGameObject.tags && param1.otherGameObject.tags.indexOf("wall") > -1)
         {
            _isHitWall = false;
         }
      }
      
      public function getHatredEntity() : IAIUnit
      {
         return null;
      }
      
      public function Stiff(param1:Number, param2:SkillParam) : void
      {
      }
      
      public function StiffBlock(param1:Number, param2:String) : void
      {
      }
      
      public function HurtDelay(param1:Number, param2:Boolean) : void
      {
      }
      
      public function ToPlayHurt() : void
      {
      }
      
      public function ToPlayBlock() : void
      {
      }
      
      public function onDamage(param1:Number) : void
      {
      }
      
      public function onDamageBeforeCheckDamgeToFriend(param1:Number) : Number
      {
         return Infinity;
      }
      
      public function SetWalkVelocity(param1:Vector2D) : void
      {
      }
      
      public function getPath() : Vector.<Vector2D>
      {
         return null;
      }
      
      public function GoToDirection(param1:Vector2D) : void
      {
      }
      
      public function toRotation(param1:Vector2D) : void
      {
      }
      
      public function TargetMove(param1:SkillParam, param2:int, param3:int) : void
      {
      }
      
      public function AtkMove(param1:Number, param2:int, param3:int) : void
      {
      }
      
      public function addHurtEffect(param1:Point) : void
      {
      }
      
      public function addHurtColorEffect() : void
      {
      }
      
      public function StartCurrentAI() : void
      {
      }
      
      public function isBati() : Boolean
      {
         return false;
      }
      
      public function isWudi() : Boolean
      {
         return false;
      }
      
      public function isRealWuDi() : Boolean
      {
         return false;
      }
      
      public function GetHpPer() : Number
      {
         return 1;
      }
      
      public function CheckProtect(param1:SkillParam, param2:Number = 1) : void
      {
      }
      
      public function getParentDamage() : Number
      {
         return 0;
      }
      
      public function get buff_huDuns() : Vector.<BuffVO>
      {
         return null;
      }
      
      public function get buff_huDun() : Boolean
      {
         return false;
      }
      
      public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
      }
      
      public function get isHide() : Boolean
      {
         return false;
      }
      
      protected function addAddDamage() : void
      {
      }
      
      public function SetAddDamage(param1:Number) : void
      {
      }
      
      public function GetAddDamage() : Number
      {
         return 0;
      }
      
      public function getSkillCurrentCd(param1:String) : Number
      {
         return 0;
      }
      
      public function GetHasSkill(param1:String) : Boolean
      {
         return true;
      }
      
      public function AddEventListenerFunc(param1:Object, param2:Function) : void
      {
         _eventFuncs.push({
            "s":param1,
            "c":param2
         });
      }
      
      public function ExecuteEventListenerFunc(param1:Boolean) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < _eventFuncs.length)
         {
            _loc2_ = _eventFuncs[_loc3_];
            _loc2_.c.call(null,param1);
            _loc3_++;
         }
      }
      
      public function RemoveEventListenerFunc(param1:Object, param2:Function) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         _loc4_ = 0;
         while(_loc4_ < _eventFuncs.length)
         {
            _loc3_ = _eventFuncs[_loc4_];
            if(_loc3_.s == param1)
            {
               _eventFuncs.splice(_loc4_,1);
               break;
            }
            _loc4_++;
         }
      }
      
      public function ClearEventListenerFunc() : void
      {
         _eventFuncs.length = 0;
      }
      
      public function GetPowerFull() : Boolean
      {
         return false;
      }
      
      public function GetPowerEmpty() : Boolean
      {
         return false;
      }
      
      public function updateStackBuff(param1:BuffVO) : void
      {
      }
      
      public function GetNoGoToSkillRange() : Boolean
      {
         return false;
      }
      
      public function GetNoAway() : Boolean
      {
         return false;
      }
      
      public function getFixedAdditional(param1:SkillParam) : Number
      {
         return 0;
      }
      
      public function getFixedAdditional2(param1:SkillParam, param2:EntityBase, param3:EntityBase) : Number
      {
         return 0;
      }
      
      public function get Ver() : int
      {
         return 0;
      }
      
      public function ExitAI(param1:AIBasic) : void
      {
      }
      
      public function GotoJump() : void
      {
      }
      
      public function GotoJumpDown() : void
      {
      }
      
      public function ToJumpByAI(param1:Boolean) : void
      {
      }
      
      public function ToJumpDownByAI(param1:Boolean) : void
      {
      }
      
      public function GetLastHasAttacked() : Boolean
      {
         return false;
      }
      
      public function GetXpFull() : Boolean
      {
         return false;
      }
      
      public function GotoWushuan(param1:String) : void
      {
      }
      
      public function GetIsTransforming() : Boolean
      {
         return false;
      }
      
      public function GotoUseMagicWeapon() : void
      {
      }
      
      public function GetManInMagicWeaponSkill() : Boolean
      {
         return false;
      }
      
      public function getMagicWeaponAtkRange() : Rectangle
      {
         return null;
      }
      
      public function GetParent() : IAIUnit
      {
         return null;
      }
      
      public function isCanHurtBy(param1:SkillParam, param2:EntityBase, param3:EntityBase) : Boolean
      {
         return true;
      }
      
      public function GetAddDamageByHpPer(param1:Number, param2:SkillConfigVO) : Number
      {
         return 1;
      }
      
      public function GetAddDamageByHpPerByHurt(param1:Number, param2:SkillConfigVO) : Number
      {
         return 1;
      }
      
      public function CheckRing(param1:SkillParam) : void
      {
      }
      
      public function GetCanTurnBack(param1:String) : Boolean
      {
         return true;
      }
      
      public function onHurted(param1:EntityBase, param2:SkillParam, param3:AttackInfoVO) : void
      {
      }
      
      public function OnCalDamageBefore(param1:EntityBase) : void
      {
      }
      
      public function OnCalDamageAfter(param1:EntityBase) : void
      {
      }
      
      public function onHurtBackToBirth(param1:Number, param2:Vector2D) : void
      {
      }
      
      public function isMianYi() : Boolean
      {
         return false;
      }
      
      public function isYunXian() : Boolean
      {
         return false;
      }
      
      public function getSeekY() : int
      {
         return 0;
      }
      
      public function get GetOnGround() : Boolean
      {
         return false;
      }
      
      public function GetAddDamageByYunXianBuff(param1:Number) : Number
      {
         return param1;
      }
      
      public function GetFansShangByBuff(param1:EntityBase) : Array
      {
         return [0,0];
      }
      
      public function GetFansShangByBuff2(param1:EntityBase, param2:*) : Number
      {
         return 0;
      }
      
      public function SetHuDunMonster(param1:GameObject) : void
      {
      }
      
      public function GetHuDunMonster() : GameObject
      {
         return null;
      }
      
      public function GetChildNum() : int
      {
         return 0;
      }
      
      public function GetSwitchAction() : Boolean
      {
         return true;
      }
      
      public function CalHurtDamage(param1:Number) : void
      {
      }
      
      public function get huDunTwoHurt() : Array
      {
         return [];
      }
      
      public function isChangeActionState() : String
      {
         return null;
      }
      
      public function getBuffAddedTimes(param1:Number, param2:Number) : Number
      {
         if(!buffAddTimes.hasOwnProperty(param1))
         {
            buffAddTimes[param1] = -param2;
         }
         return Number(buffAddTimes[param1]);
      }
      
      public function setBuffAddedTimes(param1:Number, param2:Number) : void
      {
         buffAddTimes[param1] = param2;
      }
      
      public function OnCalDamageAfterBySelf(param1:DamageInfoParam, param2:SkillParam) : void
      {
      }
      
      public function CalLastDamge(param1:Number) : Number
      {
         var _loc4_:int = 0;
         var _loc5_:Array = [];
         var _loc2_:Number = 0;
         var _loc3_:Vector.<BuffVO> = BuffManager.getIns().getEntityBuffs(this);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_].type == 117)
            {
               _loc5_.push(_loc3_[_loc4_]);
               _loc2_ += (0.8 + (1 - this.userVo.hp / this.userVo.hpMax) * 0.4) * _loc3_[_loc4_].config.attributeV1;
            }
            _loc4_++;
         }
         if(_loc5_.length > 0 && _loc2_ != 0)
         {
            _loc2_ += 1;
            param1 *= _loc2_;
            SimpleTextLog.getIns().log2("buff117=",param1,_loc2_);
         }
         return param1;
      }
      
      public function hasNoHideEffect() : Boolean
      {
         return false;
      }
      
      public function getBuffBy192V1_V2() : Array
      {
         return null;
      }
      
      public function releaseMagicTG(param1:SkillParam, param2:EntityBase) : void
      {
      }
      
      public function releaseMagicTGBySon(param1:SkillParam, param2:EntityBase, param3:EntityBase) : void
      {
      }
      
      public function CalLastDmgByAttackEntity(param1:Number, param2:EntityBase, param3:SkillParam) : void
      {
      }
      
      public function addOtherAtkDmgRate(param1:Number, param2:SkillParam, param3:EntityBase) : Number
      {
         return param1;
      }
      
      public function OnCalDamageAfterBy(param1:DamageInfoParam, param2:SkillParam, param3:EntityBase) : void
      {
      }
      
      public function OnCalDamageAfterByAt(param1:DamageInfoParam, param2:Object, param3:EntityBase) : void
      {
      }
      
      public function OnCalDamageAfterSanBi(param1:DamageInfoParam, param2:Object, param3:EntityBase) : void
      {
      }
      
      public function SetIsInHpProtect(param1:Boolean) : void
      {
         _isInHpProtect = param1;
      }
      
      public function onSanBi(param1:EntityBase) : void
      {
      }
   }
}

