package prefabs.scripts
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Vector2D;
   
   public class SandEntity extends TriggerEntity
   {
      
      private var velocity:Vector2D;
      
      public function SandEntity(param1:ObjectVO)
      {
         super(param1);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc1_:Array = this.objectVo.properties.velocity.split(";");
         this.velocity = new Vector2D(_loc1_[0],_loc1_[1]);
      }
      
      override protected function whoEnter(param1:GameObject) : void
      {
         super.whoEnter(param1);
         var _loc2_:Vector2D = this.velocity;
         param1.AddOtherVelocity(_loc2_);
      }
      
      override protected function whoExit(param1:GameObject) : void
      {
         super.whoExit(param1);
         var _loc2_:Vector2D = this.velocity.multiply(-1);
         param1.AddOtherVelocity(_loc2_);
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         if(this.gameObject.active == false)
         {
            this.gameObject.active = true;
         }
      }
      
      override public function OnDestroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Vector2D = null;
         super.OnDestroy();
         if(this.objectVo && this.objectVo.properties.removeExit)
         {
            _loc2_ = 0;
            while(_loc2_ < _enters.length)
            {
               _loc1_ = this.velocity.multiply(-1);
               _enters[_loc2_].AddOtherVelocity(_loc1_);
               _loc2_++;
            }
         }
      }
   }
}

