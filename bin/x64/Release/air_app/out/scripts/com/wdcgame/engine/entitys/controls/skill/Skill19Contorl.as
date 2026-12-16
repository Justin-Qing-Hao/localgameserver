package com.wdcgame.engine.entitys.controls.skill
{
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.utils.Pwx;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   
   public class Skill19Contorl extends SkillControl
   {
      
      private var p:Pwx;
      
      public function Skill19Contorl(param1:CharEntity, param2:String, param3:SkillParam, param4:ManResourceVO, param5:Vector2D, param6:Vector2D, param7:int)
      {
         19;
         super(param1,param2,param3,param4,param5,param6,param7);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc1_:Vector2D = this.skill.targetPostion.subtract(this.gameObject.Position);
         p = new Pwx(new Point(this.gameObject.Position.x,this.gameObject.Position.y),new Point(this.skill.targetPostion.x,this.skill.targetPostion.y),this.skill.shootSpeed,this.skill.waveHeight,this.skill.isFixedSpeed);
         this.rigidbody.Velocity = Vector2D.zero;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(!p)
         {
            return;
         }
         p.advanceTime(param1);
         this.rigidbody.position = p.Position.clone();
         this.rigidbody.rotation = p.Velocity.angle;
      }
   }
}

