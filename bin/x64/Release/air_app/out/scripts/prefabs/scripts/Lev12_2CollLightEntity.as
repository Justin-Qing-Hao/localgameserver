package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.engine.phys.RigidBody;
   
   public class Lev12_2CollLightEntity extends ComponentBase
   {
      
      private var rigidBody:RigidBody;
      
      public function Lev12_2CollLightEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.rigidBody = this.gameObject.getComponent(RigidBody) as RigidBody;
         this.rigidBody.setSensor(true,CollisionGroup.SKILL_ROLE,1048576);
         this.gameObject.tag = "trigger";
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
         if(param1.otherGameObject.tag == "items")
         {
            if(this.gameObject.objectVo.properties.hasOwnProperty("coll"))
            {
               if(param1.otherGameObject.name != this.gameObject.objectVo.properties.coll)
               {
                  return;
               }
            }
            if(this.gameObject.objectVo.properties.deleteAfterEnter)
            {
               param1.otherGameObject.TriggerIn(this.gameObject);
               this.gameObject.Destroy();
            }
         }
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         this.gameObject.active = true;
      }
   }
}

