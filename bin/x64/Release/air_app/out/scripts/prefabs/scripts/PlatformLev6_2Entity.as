package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.prefabs.scripts.DeadEntity;
   import com.wdcgame.prefabs.scripts.PlatformEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   import nape.phys.Material;
   
   public class PlatformLev6_2Entity extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var body:RigidBody;
      
      private var dead:GameObject;
      
      private var triggerGameObject:GameObject;
      
      public function PlatformLev6_2Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = PlatformEntity(this.gameObject.getComponent(PlatformEntity)).objectVo;
         body = this.gameObject.getComponent(RigidBody) as RigidBody;
         dead = new GameObject();
         var _loc2_:RigidBody = new RigidBody("kc",this.gameObject.Position.clone());
         _loc2_.addBoxCollider(0,-220,200,20);
         _loc2_.collisionGroup = 256;
         dead.addComponent(_loc2_);
         var _loc3_:ObjectVO = new ObjectVO();
         _loc3_.properties = new Dictionary();
         _loc3_.properties["whoTriggerTag"] = "all";
         dead.addComponent(new DeadEntity(_loc3_));
         dead.start();
         dead.Awake();
         _loc3_ = new ObjectVO();
         _loc3_.properties = new Dictionary();
         _loc3_.properties["whoTriggerTag"] = "player";
         triggerGameObject = new GameObject();
         var _loc1_:RigidBody = new RigidBody("kc",this.gameObject.Position.clone());
         _loc1_.addBoxCollider(0,-60,60,60);
         _loc1_.setSensor(true,268435456,2);
         var _loc4_:RigidBody = new RigidBody("kc",this.gameObject.Position.clone());
         _loc4_.addBoxCollider(0,-180,200,40);
         _loc4_.collisionGroup = 256;
         _loc4_.allowRotation = false;
         _loc4_.material = new Material(0,0,0,1,0);
         triggerGameObject.addComponent(_loc1_);
         triggerGameObject.addComponent(_loc4_);
         triggerGameObject.addComponent(new PlatformLev6_2TriggerEntity(_loc3_,this.gameObject));
         triggerGameObject.start();
         triggerGameObject.Awake();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(dead)
         {
            dead.setPosition(this.gameObject.Position.clone());
         }
         if(triggerGameObject)
         {
            triggerGameObject.setPosition(this.gameObject.Position.clone());
         }
      }
   }
}

