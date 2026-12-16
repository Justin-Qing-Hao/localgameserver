package com.wdcgame.engine.entitys.controls.skill
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.Collision2D;
   
   public class Skill5HitGameObject extends GameObject
   {
      
      private var cb:Function;
      
      public function Skill5HitGameObject(param1:Function)
      {
         super();
         this.cb = param1;
      }
      
      override public function OnCollisionEnter(param1:Collision2D) : void
      {
         super.OnCollisionEnter(param1);
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
         if(param1.gameObject == this.gameObject)
         {
            this.cb && this.cb();
         }
      }
   }
}

