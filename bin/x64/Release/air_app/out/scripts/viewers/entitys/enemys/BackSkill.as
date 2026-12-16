package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Vector2D;
   
   public class BackSkill extends ComponentBase
   {
      
      private var skp:SkillParam;
      
      public function BackSkill()
      {
         super();
      }
      
      public function setSkill(param1:SkillParam) : void
      {
         this.skp = param1;
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         var _loc3_:RigidBody = null;
         var _loc2_:Vector2D = null;
         super.OnSensorEnter(param1);
         if(param1 && param1.otherGameObject && param1.otherGameObject.tags.indexOf("wall") > -1)
         {
            _loc3_ = this.gameObject.getComponent(RigidBody) as RigidBody;
            if(_loc3_)
            {
               _loc2_ = _loc3_.Velocity;
               _loc2_.x *= -1;
               _loc3_.Velocity = _loc2_;
            }
         }
      }
   }
}

