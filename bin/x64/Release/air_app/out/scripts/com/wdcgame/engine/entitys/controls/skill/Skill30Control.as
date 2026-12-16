package com.wdcgame.engine.entitys.controls.skill
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.controls.PlayerControlBase;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.Vector2D;
   
   public class Skill30Control extends SkillControl
   {
      
      private var _ang:Number;
      
      private var _playerControl:PlayerControlBase;
      
      private var _AngleMin:Number;
      
      private var _AngleMax:Number;
      
      private var targetDis:Vector2D;
      
      private var _interval:Number;
      
      private var currTime:Number;
      
      private var _angOffset:Number;
      
      private var tpos:Vector2D;
      
      private var _velocity:Vector2D;
      
      private var force:Vector2D;
      
      public function Skill30Control(param1:CharEntity, param2:String, param3:SkillParam, param4:ManResourceVO, param5:Vector2D, param6:Vector2D, param7:int)
      {
         super(param1,param2,param3,param4,param5,param6,param7);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._interval = this.skill.yyxp2Param.interval || 0.1;
         this._angOffset = this.skill.yyxp2Param.angOffset || 1;
         this._angOffset = MathUtils.jiaoDu2Hudu(this._angOffset);
         this.currTime = this._interval;
         if(skill.useDefaultAngle)
         {
            _ang = this.skill.defaultAngle;
         }
         else
         {
            _ang = 0;
         }
         tpos = this._parent.GetPosition().clone();
         if(this._direction.x < 0)
         {
            _ang = 180 - _ang;
            tpos.x += this.skill.targetOffset.x * -1;
            tpos.y += this.skill.targetOffset.y;
         }
         else
         {
            tpos.x += this.skill.targetOffset.x;
            tpos.y += this.skill.targetOffset.y;
         }
         _velocity = Vector2D.getV2(1,0);
         _velocity.angle = MathUtils.jiaoDu2Hudu(_ang);
         _velocity.x *= this.skill.shootSpeed;
         _velocity.y *= this.skill.shootSpeed;
         force = Vector2D.getV2(0,0);
         targetDis = Vector2D.getV2(0,0);
         doAng();
         this.gameObject.rotation = _ang;
      }
      
      override protected function needSizeBodyByABConfig() : Boolean
      {
         return true;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         this.currTime -= param1;
         if(this.currTime <= 0)
         {
            targetDis.x = tpos.x - this.gameObject.Position.x;
            targetDis.y = tpos.y - this.gameObject.Position.y;
            targetDis.normalize();
            targetDis.x *= this.skill.shootSpeed;
            targetDis.y *= this.skill.shootSpeed;
            force.x = targetDis.x - _velocity.x;
            force.y = targetDis.y - _velocity.y;
            force.x *= 0.3333333333333333;
            force.y *= 0.3333333333333333;
            if(force.angle2 > 360 - this._angOffset)
            {
               force.angle = MathUtils.jiaoDu2Hudu(360 - this._angOffset);
            }
            _velocity.x += force.x;
            _velocity.y += force.y;
            doAng();
         }
      }
      
      private function doAng() : void
      {
         var _loc2_:Number = this.skill.shootSpeed;
         var _loc3_:Number = _velocity.x;
         var _loc4_:Number = _velocity.y;
         var _loc1_:Vector2D = rigidbody.Velocity;
         _loc1_.x = GameFrame.normalToBodyVelocityNumber(_loc3_);
         _loc1_.y = GameFrame.normalToBodyVelocityNumber(_loc4_);
         rigidbody.Velocity = _loc1_;
         if(this._direction.x < 0)
         {
            this.rigidbody.rotation = _loc1_.angle - 3.141592653589793;
         }
         else
         {
            this.rigidbody.rotation = _loc1_.angle;
         }
      }
      
      override protected function Destroy1() : void
      {
         super.Destroy1();
         if(targetDis)
         {
            targetDis.dispose();
         }
         if(force)
         {
            force.dispose();
         }
      }
   }
}

