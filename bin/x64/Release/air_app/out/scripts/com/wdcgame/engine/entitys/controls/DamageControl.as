package com.wdcgame.engine.entitys.controls
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.engine.ui.Camera2;
   
   public class DamageControl extends ComponentBase
   {
      
      private var rigidbody:RigidBody;
      
      private var damage:Number;
      
      private var skill:SkillParam;
      
      public function DamageControl(param1:SkillParam, param2:Number)
      {
         super();
         this.skill = param1;
         this.damage = param2;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.updateEnabled = false;
         rigidbody = gameObject.getComponent(RigidBody) as RigidBody;
      }
      
      override public function OnCollisionEnter(param1:Collision2D) : void
      {
         super.OnCollisionEnter(param1);
         if(param1.body == this.rigidbody)
         {
            onHurt(param1);
         }
      }
      
      override public function OnSensorOnGoing(param1:Collision2D) : void
      {
         super.OnSensorOnGoing(param1);
         if(param1.body == this.rigidbody)
         {
            onHurt(param1);
         }
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
         if(param1.body == this.rigidbody)
         {
            onHurt(param1);
         }
      }
      
      private function onHurt(param1:Collision2D) : void
      {
         var _loc3_:EntityBase = param1.otherGameObject.getComponent(EntityBase) as EntityBase;
         var _loc4_:EntityBase = param1.gameObject.parentGameObject.getComponent(EntityBase) as EntityBase;
         if(!_loc3_)
         {
            return;
         }
         var _loc5_:int = GameFrame.battleModelManager.getAttackedTotalNum(this.gameObject.Id,skill.skillConfig.id,_loc3_.userVo.Id);
         if(_loc5_ >= skill.atkMax)
         {
            return;
         }
         var _loc2_:Number = GameFrame.battleModelManager.getAttackedTime(this.gameObject.Id,skill.skillConfig.id,_loc3_.userVo.Id);
         if(GameFrame.time - _loc2_ < skill.atkInterval)
         {
            return;
         }
         if(_loc3_)
         {
            if(skill.hurtDelay > 0)
            {
               _loc3_.HurtDelay(skill.hurtDelay,true);
               GameFrame.juggler.delayCall(onHurtDelay,skill.hurtDelay,skill,param1);
               return;
            }
            GameFrame.battleModelManager.setAttackedTotalNum(this.gameObject.Id,skill.skillConfig.id,_loc3_.userVo.Id,1);
            GameFrame.battleModelManager.setAttackedTime(this.gameObject.Id,skill.skillConfig.id,_loc3_.userVo.Id,GameFrame.time);
            this.skill.attDir = _loc4_.gameObject.DirectionX;
            this.skill.attPos = _loc4_.gameObject.Position.clone();
            this.skill.attSkillPos = param1.gameObject.Position.clone();
            if(skill.attackCenterOffset != null)
            {
               this.skill.attSkillPos.x += param1.gameObject.DirectionX * this.skill.attackCenterOffset.x;
               this.skill.attSkillPos.y += this.skill.attackCenterOffset.y;
            }
            _loc4_.ReleaseBuff(this.skill,_loc3_);
            if(skill.hasDamage)
            {
               _loc3_.onDamage(-this.damage);
            }
            _loc3_.Stiff(this.skill.stiff,null);
            _loc3_.TargetMove(this.skill,-1,-1);
            if(skill.shakeOnHit)
            {
               Camera2.Ins.Shake();
            }
            if(skill.attackedSwitchAction != null)
            {
               _loc4_.ToIdle();
               _loc4_.ToAttack(skill.attackedSwitchAction);
            }
         }
      }
      
      private function onHurtDelay(param1:SkillParam, param2:Collision2D) : void
      {
         param1.hurtDelay = 0;
         onHurt(param2);
      }
   }
}

