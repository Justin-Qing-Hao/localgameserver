package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.prefabs.scripts.PlatformEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   
   public class PlatformMagicLev8_4Entity extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var body:RigidBody;
      
      private var triggerGameObject:GameObject;
      
      public function PlatformMagicLev8_4Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc5_:ObjectVO = null;
         var _loc6_:int = 0;
         var _loc3_:Array = null;
         super.Awake();
         this._objectVo = PlatformEntity(this.gameObject.getComponent(PlatformEntity)).objectVo;
         body = this.gameObject.getComponent(RigidBody) as RigidBody;
         _loc5_ = new ObjectVO();
         _loc5_.properties = new Dictionary();
         _loc5_.properties["whoTriggerTag"] = "player";
         triggerGameObject = new GameObject();
         var _loc2_:RigidBody = new RigidBody("kc",this.gameObject.Position.clone());
         var _loc4_:Array = this._objectVo.properties.triggerRecs.split("|");
         var _loc1_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc6_].split(",");
            if(_loc3_.length == 1 && _loc3_[0] == "")
            {
               _loc3_ = [0,0,100,100];
            }
            _loc1_.push(_loc3_);
            _loc6_++;
         }
         _loc2_.addBoxCollider(_loc1_[0][0],_loc1_[0][1],_loc1_[0][2],_loc1_[0][3]);
         _loc2_.setSensor(true,268435456,2);
         triggerGameObject.addComponent(_loc2_);
         triggerGameObject.addComponent(new PlatformLev6_2TriggerEntity(_loc5_,this.gameObject));
         triggerGameObject.start();
         triggerGameObject.Awake();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(triggerGameObject)
         {
            triggerGameObject.setPosition(this.gameObject.Position.clone());
         }
      }
   }
}

