package com.wdcgame.engine.entitys.controls.skill
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   
   public class Skill17CatchSkill extends ComponentBase
   {
      
      private var parChar:CharEntity;
      
      private var parGa:GameObject;
      
      private var followGa:GameObject;
      
      public function Skill17CatchSkill(param1:GameObject, param2:CharEntity, param3:GameObject)
      {
         super();
         this.followGa = param1;
         this.parGa = param3;
         this.parChar = param2;
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
         if(param1.otherGameObject == this.parGa)
         {
            this.gameObject.FlagDelete();
            if(this.followGa)
            {
               this.followGa.FlagDelete();
            }
         }
      }
   }
}

