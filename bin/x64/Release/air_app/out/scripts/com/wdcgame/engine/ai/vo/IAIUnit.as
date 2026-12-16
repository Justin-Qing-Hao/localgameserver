package com.wdcgame.engine.ai.vo
{
   import com.wdcgame.engine.ai.actions.AIBasic;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.steering.CarBase;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Rectangle;
   
   public interface IAIUnit
   {
      
      function get Id() : Number;
      
      function GetInAttackRange(param1:String) : Boolean;
      
      function ToPlayAlert() : void;
      
      function get Steer() : CarBase;
      
      function GotoAlert() : void;
      
      function GotoStop(param1:Number) : void;
      
      function GotoRunByPathNoBack(param1:int) : void;
      
      function GotoWalkByPathNoBack() : void;
      
      function GetRunSpeed() : Number;
      
      function get GetOnGround() : Boolean;
      
      function get CanAI() : Boolean;
      
      function get CanWalk() : Boolean;
      
      function get CanSkill() : Boolean;
      
      function get GetCanSkillByYunXuan() : Boolean;
      
      function get CanAttack() : Boolean;
      
      function set CanAI(param1:Boolean) : void;
      
      function get isDie() : Boolean;
      
      function get deleted() : Boolean;
      
      function get isHide() : Boolean;
      
      function ToAttack(param1:String, param2:String = null) : void;
      
      function OnAlertExitStay() : void;
      
      function OnAlertEnterStay(param1:Number) : void;
      
      function GetCurrentAnimaName() : String;
      
      function ToPlayAttack(param1:String) : void;
      
      function ToPlayWalk() : void;
      
      function ToPlayRun() : void;
      
      function ToPlayStop() : void;
      
      function ToPlayHurt() : void;
      
      function GetHatred() : Boolean;
      
      function getHatredEntity() : IAIUnit;
      
      function GetHurting() : Boolean;
      
      function GetNoWaiting() : Boolean;
      
      function GetNoGoToSkillRange() : Boolean;
      
      function GetNoAway() : Boolean;
      
      function GetNoWalkBack() : Boolean;
      
      function GetManOnView() : Boolean;
      
      function GetEnemyManOnView() : Boolean;
      
      function GotoRun() : void;
      
      function GotoRunBack() : void;
      
      function GotoWait(param1:Number) : void;
      
      function SetDirection(param1:Vector2D) : void;
      
      function SetPosition(param1:Vector2D) : void;
      
      function GoToPlay(param1:String, param2:int) : void;
      
      function ClearCurrentAI() : void;
      
      function PauseCurrentAI() : void;
      
      function StartCurrentAI() : void;
      
      function GetDirection() : Vector2D;
      
      function GetDirectionX() : Number;
      
      function GetDirectionY() : Number;
      
      function GetPosition() : Vector2D;
      
      function GetWalkSpeed() : Number;
      
      function GotoPatrol(param1:Number) : void;
      
      function GotoWalkBack(param1:Number) : void;
      
      function GotoWalkBackHitWall(param1:Number) : void;
      
      function GoToWalk() : void;
      
      function GoToDie() : void;
      
      function GoToIdle() : void;
      
      function ToIdle() : void;
      
      function ToWalk(param1:Vector2D) : void;
      
      function ToRun() : void;
      
      function ToDie() : void;
      
      function ToJump() : void;
      
      function GetCurrentActionState() : String;
      
      function GoToAttack(param1:String, param2:Vector.<IAIUnit>) : void;
      
      function StopAI(param1:AIBasic) : void;
      
      function SetVelocity(param1:Vector2D) : void;
      
      function SetWalkVelocity(param1:Vector2D) : void;
      
      function GetIsInAttackIng() : Boolean;
      
      function ToPlayIdle() : void;
      
      function GotoJump() : void;
      
      function GotoJumpDown() : void;
      
      function ToJumpByAI(param1:Boolean) : void;
      
      function ToJumpDownByAI(param1:Boolean) : void;
      
      function GotoSeek(param1:IAIUnit, param2:Object) : void;
      
      function GotoAway(param1:IAIUnit, param2:Object) : void;
      
      function GotoFollow(param1:IAIUnit, param2:Object) : void;
      
      function GotoFollowFly(param1:IAIUnit, param2:Object) : void;
      
      function GotoTelePort(param1:IAIUnit, param2:Object) : void;
      
      function getFollowEntity() : IAIUnit;
      
      function GetAttackRange(param1:String) : Rectangle;
      
      function GetAttackRangeLocal(param1:String) : Rectangle;
      
      function GetManInAttackRangeView(param1:String) : Vector.<IAIUnit>;
      
      function GetManInRange(param1:Rectangle, param2:IAIUnit) : Boolean;
      
      function RelaseSkill(param1:SkillConfigVO, param2:Vector2D, param3:Vector2D) : void;
      
      function Seek(param1:Vector2D) : void;
      
      function GetHitWall() : Boolean;
      
      function GetHitWallDirection() : Vector2D;
      
      function getAtkPointV() : Vector2D;
      
      function getHitPointV() : Vector2D;
      
      function getSeekY() : int;
      
      function Stiff(param1:Number, param2:SkillParam) : void;
      
      function onDamage(param1:Number) : void;
      
      function get gameObject() : GameObject;
      
      function GoToDirection(param1:Vector2D) : void;
      
      function toRotation(param1:Vector2D) : void;
      
      function GetHpPer() : Number;
      
      function GetParent() : IAIUnit;
      
      function GetPowerFull() : Boolean;
      
      function GetPowerEmpty() : Boolean;
      
      function getSkillCurrentCd(param1:String) : Number;
      
      function GetHasSkill(param1:String) : Boolean;
      
      function AddEventListenerFunc(param1:Object, param2:Function) : void;
      
      function RemoveEventListenerFunc(param1:Object, param2:Function) : void;
      
      function ClearEventListenerFunc() : void;
      
      function ExecuteEventListenerFunc(param1:Boolean) : void;
      
      function ExitAI(param1:AIBasic) : void;
      
      function get Ver() : int;
      
      function GetLastHasAttacked() : Boolean;
      
      function GetXpFull() : Boolean;
      
      function GotoWushuan(param1:String) : void;
      
      function GetIsTransforming() : Boolean;
      
      function GotoUseMagicWeapon() : void;
      
      function GetManInMagicWeaponSkill() : Boolean;
      
      function GetCanTurnBack(param1:String) : Boolean;
      
      function GetChildNum() : int;
      
      function GetSwitchAction() : Boolean;
      
      function isChangeActionState() : String;
      
      function hasNoHideEffect() : Boolean;
   }
}

