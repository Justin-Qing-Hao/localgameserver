package com.wdcgame.engine.entitys
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.AITree;
   import com.wdcgame.engine.ai.actions.AIBasic;
   import com.wdcgame.engine.ai.actions.AttackAI;
   import com.wdcgame.engine.ai.actions.AwayAI;
   import com.wdcgame.engine.ai.actions.FollowAI;
   import com.wdcgame.engine.ai.actions.FollowFlyAI;
   import com.wdcgame.engine.ai.actions.FollowPathAI;
   import com.wdcgame.engine.ai.actions.IdleAI;
   import com.wdcgame.engine.ai.actions.JumpAI;
   import com.wdcgame.engine.ai.actions.JumpDownAI;
   import com.wdcgame.engine.ai.actions.RandomWalkAI;
   import com.wdcgame.engine.ai.actions.RotationAI;
   import com.wdcgame.engine.ai.actions.SeekAI;
   import com.wdcgame.engine.ai.actions.TelePortAI;
   import com.wdcgame.engine.ai.actions.WalkAI;
   import com.wdcgame.engine.ai.actions.WalkBackAI;
   import com.wdcgame.engine.ai.actions.WallBackHitWallAI;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.managers.BehaviorManager;
   import com.wdcgame.engine.model.GameEvent;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.steering.CarBase;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.vo.UserVO;
   import prefabs.scripts.ManEntity;
   
   public class AIControl extends ComponentBase implements IAIUnit
   {
      
      private var _aiId:Number;
      
      private var aiTree:AITree;
      
      private var _ai:AIBasic;
      
      private var _entity:EntityBase;
      
      private var _nowTime:Number = 0;
      
      private var aiDelay:Number = 0;
      
      private var aiRefreshRate:Number;
      
      private var _setXP:Boolean;
      
      private var _hpProtectCfg:Object;
      
      private var _hpProtectControl:AIHpProtectControl;
      
      public function AIControl(param1:Number, param2:Number, param3:Number)
      {
         this._aiId = param1;
         this.aiDelay = param2;
         this.aiRefreshRate = param3;
         super();
      }
      
      public function get CanWalk() : Boolean
      {
         return _entity.CanWalk;
      }
      
      public function get CanSkill() : Boolean
      {
         return _entity.CanSkill;
      }
      
      public function get GetCanSkillByYunXuan() : Boolean
      {
         return _entity.GetCanSkillByYunXuan;
      }
      
      public function get CanAttack() : Boolean
      {
         return _entity.CanAttack;
      }
      
      public function Stiff(param1:Number, param2:SkillParam) : void
      {
      }
      
      public function ToPlayHurt() : void
      {
      }
      
      override public function get isDie() : Boolean
      {
         return _entity.isDie;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         aiTree = BehaviorManager.getIns().createAIByAIid(_aiId,this);
         _entity = this.gameObject.getComponent(EntityBase) as EntityBase;
         if(_hpProtectCfg)
         {
            _hpProtectControl = new AIHpProtectControl(_entity,_hpProtectCfg);
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         if(this.deleted)
         {
            return;
         }
         if(_hpProtectControl)
         {
            _hpProtectControl.advanceTime(param1);
            if(_hpProtectControl.GetIsInAttackIng())
            {
               return;
            }
            if(_hpProtectControl.deleted)
            {
               _hpProtectControl = null;
            }
         }
         super.doInAdvance(param1);
         _nowTime += param1;
         if(aiDelay > 0)
         {
            aiDelay -= param1;
         }
         if(isNaN(this.aiDelay))
         {
            this.aiDelay = 0;
            _nowTime = 1;
         }
         if(isNaN(this.aiRefreshRate) == false && aiRefreshRate > 0)
         {
            if(_nowTime >= this.aiRefreshRate && aiDelay <= 0)
            {
               aiTree.execute(this);
               _nowTime -= this.aiRefreshRate;
            }
         }
         else if(_nowTime >= 1 && aiDelay <= 0)
         {
            aiTree.execute(this);
            _nowTime -= 1;
         }
      }
      
      public function get Id() : Number
      {
         return this.gameObject.Id;
      }
      
      public function GetInAttackRange(param1:String) : Boolean
      {
         return true;
      }
      
      public function ToPlayAlert() : void
      {
      }
      
      public function get Steer() : CarBase
      {
         return null;
      }
      
      public function GotoAlert() : void
      {
      }
      
      public function GotoStop(param1:Number) : void
      {
      }
      
      public function GotoRunByPathNoBack(param1:int) : void
      {
      }
      
      public function GotoWalkByPathNoBack() : void
      {
         var _loc1_:Vector.<Vector2D> = _entity.getPath();
         _ai = new FollowPathAI(this,_loc1_,2147483647);
         _ai.start();
      }
      
      public function GetRunSpeed() : Number
      {
         return 0;
      }
      
      public function get CanAI() : Boolean
      {
         return _entity.CanAI;
      }
      
      public function set CanAI(param1:Boolean) : void
      {
         _entity.CanAI = param1;
      }
      
      public function get ai() : AIBasic
      {
         return _ai;
      }
      
      public function ToAttack(param1:String, param2:String = null) : void
      {
         _entity.ToAttack(param1,param2);
      }
      
      public function OnAlertExitStay() : void
      {
      }
      
      public function OnAlertEnterStay(param1:Number) : void
      {
      }
      
      public function GetCurrentAnimaName() : String
      {
         return null;
      }
      
      public function ToPlayAttack(param1:String) : void
      {
      }
      
      public function ToPlayWalk() : void
      {
      }
      
      public function ToPlayRun() : void
      {
      }
      
      public function ToPlayStop() : void
      {
      }
      
      public function GetHatred() : Boolean
      {
         return _entity.getHatredEntity() != null;
      }
      
      public function GetHurting() : Boolean
      {
         return false;
      }
      
      public function GetManOnView() : Boolean
      {
         return false;
      }
      
      public function GotoRun() : void
      {
      }
      
      public function GotoRunBack() : void
      {
      }
      
      public function GotoWait(param1:Number) : void
      {
         _ai = new IdleAI(this,param1);
         _ai.start();
         AIDebug.Log("_ai=" + _ai);
      }
      
      public function SetDirection(param1:Vector2D) : void
      {
         var _loc2_:Vector2D = param1.clone();
         if(this.gameObject.orientation == "scalex")
         {
            if(_loc2_.x == 0)
            {
               return;
            }
            _loc2_.y = 1;
            if(_loc2_.x < 0)
            {
               _loc2_.x = -1;
            }
            if(_loc2_.x > 0)
            {
               _loc2_.x = 1;
            }
         }
         else if(this.gameObject.orientation == "rotation")
         {
         }
         _entity.SetDirection(_loc2_);
      }
      
      public function SetPosition(param1:Vector2D) : void
      {
      }
      
      public function GoToPlay(param1:String, param2:int) : void
      {
      }
      
      public function ClearCurrentAI() : void
      {
         if(_ai != null)
         {
            _ai.destroy();
            _ai = null;
         }
      }
      
      public function PauseCurrentAI() : void
      {
         if(_ai != null)
         {
            _ai.pause();
         }
      }
      
      public function StartCurrentAI() : void
      {
         if(_ai != null)
         {
            _ai.start();
         }
      }
      
      public function SetGetCDConNode(param1:Number) : void
      {
         if(this.aiTree)
         {
            this.aiTree.setGetCDConNode(param1);
         }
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
      
      public function GetPosition() : Vector2D
      {
         return this.gameObject.Position;
      }
      
      public function GetWalkSpeed() : Number
      {
         return _entity.GetWalkSpeed();
      }
      
      public function GotoPatrol(param1:Number) : void
      {
         _ai = new RandomWalkAI(this,param1);
         _ai.start();
         AIDebug.Log("_ai=" + _ai);
      }
      
      public function GotoWalkBack(param1:Number) : void
      {
         if(param1 == 0)
         {
            param1 = 2147483647;
         }
         _ai = new WalkBackAI(this,param1);
         _ai.start();
         AIDebug.Log("_ai=" + _ai);
      }
      
      public function GotoWalkBackHitWall(param1:Number) : void
      {
         if(param1 == 0)
         {
            param1 = 2147483647;
         }
         _ai = new WallBackHitWallAI(this,param1);
         _ai.start();
         AIDebug.Log("_ai=" + _ai,"time=" + param1);
      }
      
      public function GoToWalk() : void
      {
         _ai = new WalkAI(this,2147483647);
         _ai.start();
         AIDebug.Log("_ai=" + _ai);
      }
      
      public function GoToDie() : void
      {
      }
      
      public function GoToIdle() : void
      {
      }
      
      public function ToIdle() : void
      {
      }
      
      public function ToWalk(param1:Vector2D) : void
      {
         _entity.ToWalk(param1);
      }
      
      public function ToRun() : void
      {
      }
      
      public function ToDie() : void
      {
      }
      
      public function ToJump() : void
      {
      }
      
      public function GetCurrentActionState() : String
      {
         return _entity.GetCurrentActionState();
      }
      
      public function GoToAttack(param1:String, param2:Vector.<IAIUnit>) : void
      {
         _ai = new AttackAI(this,param1);
         _ai.start();
         AIDebug.Log("_ai=" + _ai);
      }
      
      public function StopAI(param1:AIBasic) : void
      {
         if(deleted)
         {
            return;
         }
         _entity.SetVelocity(Vector2D.zero);
         if(_entity.isDie)
         {
            return;
         }
         if(_entity.GetCurrentActionState() != "protect")
         {
            _entity.ToIdle();
         }
         _entity.ExecuteEventListenerFunc(false);
      }
      
      public function ExitAI(param1:AIBasic) : void
      {
         AIDebug.Log("ExitAI : " + param1);
         if(deleted)
         {
            return;
         }
         _entity.SetVelocity(Vector2D.zero);
         if(_entity.isDie)
         {
            return;
         }
         _entity.ToIdle();
         _entity.ExecuteEventListenerFunc(true);
      }
      
      public function ExecuteEventListenerFunc(param1:Boolean) : void
      {
      }
      
      public function dispatchEventWith(param1:String) : void
      {
         dispatchEvent(new GameEvent(param1,this));
      }
      
      public function SetVelocity(param1:Vector2D) : void
      {
         _entity.SetVelocity(param1);
      }
      
      public function GetIsInAttackIng() : Boolean
      {
         return _entity.GetIsInAttackIng();
      }
      
      public function GetNoWaiting() : Boolean
      {
         var _loc1_:Boolean = _ai && _ai is IdleAI;
         _loc1_ = !_loc1_;
         if(_ai && _ai.deleted)
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
      
      public function GetNoAway() : Boolean
      {
         var _loc1_:Boolean = _ai && _ai is AwayAI;
         _loc1_ = !_loc1_;
         if(_ai && _ai.deleted)
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
      
      public function GetNoWalkBack() : Boolean
      {
         var _loc1_:Boolean = _ai && _ai is WalkBackAI;
         if(!_loc1_)
         {
            _loc1_ = _ai && _ai is WallBackHitWallAI;
         }
         _loc1_ = !_loc1_;
         if(_ai && _ai.deleted)
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
      
      public function GetNoGoToSkillRange() : Boolean
      {
         var _loc1_:Boolean = _ai && _ai is SeekAI;
         if(_loc1_)
         {
            if(!SeekAI(_ai).skillRange)
            {
               _loc1_ = false;
            }
         }
         _loc1_ = !_loc1_;
         if(_ai && _ai.deleted)
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
      
      public function ToPlayIdle() : void
      {
      }
      
      public function GotoFollow(param1:IAIUnit, param2:Object) : void
      {
         AIDebug.Log("AIControl.GotoFollow",param1);
         _ai = new FollowAI(this,param1,2147483647,param2 as Point);
         _ai.start();
      }
      
      public function GotoFollowFly(param1:IAIUnit, param2:Object) : void
      {
         AIDebug.Log("AIControl.GotoFollowFly",param1);
         _ai = new FollowFlyAI(this,param1,2147483647,param2 as Point);
         _ai.start();
      }
      
      public function GotoTelePort(param1:IAIUnit, param2:Object) : void
      {
         AIDebug.Log("AIControl.GotoTelePort",param1);
         _ai = new TelePortAI(this,param1,param2 as Point,2147483647);
         _ai.start();
         AIDebug.Log("_ai=" + _ai);
      }
      
      public function GotoSeek(param1:IAIUnit, param2:Object) : void
      {
         var _loc3_:Rectangle = null;
         AIDebug.Log("AIControl.GotoSeek",param1);
         if(!param2)
         {
            _ai = new SeekAI(this,param1,2,null,null,false);
         }
         else
         {
            if(param2.ac == "magicWeapon")
            {
               _loc3_ = _entity.getMagicWeaponAtkRange();
            }
            else
            {
               if(!SkillConfigVO(this._entity.userVo.configVo.skills[param2.ac]))
               {
                  throw new NullError(this._entity.userVo.configVo.name + "中没有_" + param2.ac);
               }
               _loc3_ = SkillConfigVO(this._entity.userVo.configVo.skills[param2.ac]).atkRange;
            }
            _ai = new SeekAI(this,param1,param2.time,_loc3_,param2.ac,param2.stopOut == 1,param2.rule);
         }
         _ai.start();
      }
      
      public function GotoAway(param1:IAIUnit, param2:Object) : void
      {
         _ai = new AwayAI(this,param1,Number(param2));
         _ai.start();
         AIDebug.Log("_ai=" + _ai);
      }
      
      public function GotoJump() : void
      {
         _ai = new JumpAI(this);
         _ai.start();
      }
      
      public function GotoJumpDown() : void
      {
         _ai = new JumpDownAI(this);
         _ai.start();
      }
      
      public function GetAttackRange(param1:String) : Rectangle
      {
         return null;
      }
      
      public function GetAttackRangeLocal(param1:String) : Rectangle
      {
         return null;
      }
      
      public function GetEnemyManOnView() : Boolean
      {
         return _entity.GetEnemyManOnView();
      }
      
      public function GetManInAttackRangeView(param1:String) : Vector.<IAIUnit>
      {
         return _entity.GetManInAttackRangeView(param1);
      }
      
      public function RelaseSkill(param1:SkillConfigVO, param2:Vector2D, param3:Vector2D) : void
      {
      }
      
      public function Seek(param1:Vector2D) : void
      {
      }
      
      public function GetHitWall() : Boolean
      {
         return _entity.GetHitWall();
      }
      
      public function GetHitWallDirection() : Vector2D
      {
         return _entity.GetHitWallDirection();
      }
      
      public function getAtkPointV() : Vector2D
      {
         return _entity.getAtkPointV();
      }
      
      public function getHitPointV() : Vector2D
      {
         return _entity.getHitPointV();
      }
      
      public function getHatredEntity() : IAIUnit
      {
         return _entity.getHatredEntity();
      }
      
      public function onDamage(param1:Number) : void
      {
      }
      
      override public function OnDestroy() : void
      {
         if(_ai)
         {
            ClearCurrentAI();
         }
         super.OnDestroy();
      }
      
      public function SetWalkVelocity(param1:Vector2D) : void
      {
         _entity.SetWalkVelocity(param1);
      }
      
      public function GoToDirection(param1:Vector2D) : void
      {
         _ai = new RotationAI(this,param1,5);
         _ai.start();
      }
      
      public function toRotation(param1:Vector2D) : void
      {
         _entity.toRotation(param1);
      }
      
      public function GetHpPer() : Number
      {
         return _entity.GetHpPer();
      }
      
      public function getFollowEntity() : IAIUnit
      {
         return _entity.getFollowEntity();
      }
      
      public function GetManInRange(param1:Rectangle, param2:IAIUnit) : Boolean
      {
         return _entity.GetManInRange(param1,param2);
      }
      
      public function get isHide() : Boolean
      {
         return false;
      }
      
      public function getSkillCurrentCd(param1:String) : Number
      {
         return _entity.getSkillCurrentCd(param1);
      }
      
      public function GetHasSkill(param1:String) : Boolean
      {
         return _entity.GetHasSkill(param1);
      }
      
      public function AddEventListenerFunc(param1:Object, param2:Function) : void
      {
         _entity.AddEventListenerFunc(param1,param2);
      }
      
      public function RemoveEventListenerFunc(param1:Object, param2:Function) : void
      {
         _entity.RemoveEventListenerFunc(param1,param2);
      }
      
      public function GetPowerFull() : Boolean
      {
         return _entity.GetPowerFull();
      }
      
      public function GetPowerEmpty() : Boolean
      {
         return _entity.GetPowerEmpty();
      }
      
      public function get Ver() : int
      {
         return aiTree.Ver;
      }
      
      public function CompleteAc(param1:String) : void
      {
         if(_ai)
         {
            _ai.exit();
         }
      }
      
      public function ToJumpByAI(param1:Boolean) : void
      {
         _entity.ToJumpByAI(param1);
      }
      
      public function ToJumpDownByAI(param1:Boolean) : void
      {
         _entity.ToJumpDownByAI(param1);
      }
      
      public function GetLastHasAttacked() : Boolean
      {
         return _entity.GetLastHasAttacked();
      }
      
      public function GetXpFull() : Boolean
      {
         return _entity.GetXpFull();
      }
      
      public function GotoWushuan(param1:String) : void
      {
         var _loc2_:int = 0;
         if(_setXP == false)
         {
            _loc2_ = int(UserVO(ManEntity(_entity).userVo).getTakeSkillByAc(param1).skid);
            UserVO(ManEntity(_entity).userVo).setTakeSkill(_loc2_,-1,"skillXp");
            _setXP = true;
         }
         ManEntity(_entity).toWushuan();
      }
      
      public function GetIsTransforming() : Boolean
      {
         return _entity.GetIsTransforming();
      }
      
      public function GotoUseMagicWeapon() : void
      {
         _entity.GotoUseMagicWeapon();
      }
      
      public function GetManInMagicWeaponSkill() : Boolean
      {
         return _entity.GetManInMagicWeaponSkill();
      }
      
      public function GetParent() : IAIUnit
      {
         return _entity.GetParent();
      }
      
      public function GetCanTurnBack(param1:String) : Boolean
      {
         return _entity.GetCanTurnBack(param1);
      }
      
      public function getSeekY() : int
      {
         return _entity.getSeekY();
      }
      
      public function get GetOnGround() : Boolean
      {
         return _entity.GetOnGround;
      }
      
      public function GetChildNum() : int
      {
         return _entity.GetChildNum();
      }
      
      public function GetSwitchAction() : Boolean
      {
         return _entity.GetSwitchAction();
      }
      
      public function isChangeActionState() : String
      {
         return _entity.isChangeActionState();
      }
      
      public function ClearEventListenerFunc() : void
      {
         _entity.ClearEventListenerFunc();
      }
      
      public function hasNoHideEffect() : Boolean
      {
         return false;
      }
      
      public function addHpProtectControl(param1:Object) : void
      {
         _hpProtectCfg = param1;
      }
   }
}

