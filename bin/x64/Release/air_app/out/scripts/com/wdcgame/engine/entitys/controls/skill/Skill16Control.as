package com.wdcgame.engine.entitys.controls.skill
{
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.Vector2D;
   
   public class Skill16Control extends SkillControl
   {
      
      private var dir:Vector2D;
      
      private var parPos:Vector2D;
      
      public function Skill16Control(param1:CharEntity, param2:String, param3:SkillParam, param4:ManResourceVO, param5:Vector2D, param6:Vector2D, param7:int)
      {
         parPos = param1.GetPosition().clone();
         parPos.x += param3.arrowCenterDistanceX;
         parPos.y += param3.arrowCenterDistanceY;
         super(param1,param2,param3,param4,param5,param6,param7);
      }
      
      override public function Awake() : void
      {
         this.dir = new Vector2D(this.skill.x,this.skill.y);
         super.Awake();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this.rigidbody)
         {
            if(this.dir)
            {
               this.dir.angle += MathUtils.jiaoDu2Hudu(param1 * this.skill.rotationSpeed) * this.skill.autoRotationDir;
               this.dir.length += param1 * this.skill.speedX;
               this.rigidbody.position = this.dir.add(this.parPos);
            }
         }
      }
      
      override protected function followParentPosition() : void
      {
         parPos = this._parent.GetPosition().clone();
         parPos.x += skill.arrowCenterDistanceX;
         parPos.y += skill.arrowCenterDistanceY;
      }
   }
}

