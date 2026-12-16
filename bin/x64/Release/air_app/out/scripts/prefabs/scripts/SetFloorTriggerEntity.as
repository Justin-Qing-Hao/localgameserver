package prefabs.scripts
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.managers.Map;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.geom.Rectangle;
   
   public class SetFloorTriggerEntity extends TriggerEntity
   {
      
      private var open:Boolean;
      
      public function SetFloorTriggerEntity(param1:ObjectVO)
      {
         super(param1);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.open = this.objectVo.properties.open;
      }
      
      override protected function whoEnter(param1:GameObject) : void
      {
         var _loc6_:int = 0;
         var _loc5_:RigidBody = null;
         super.whoEnter(param1);
         var _loc2_:Rectangle = new Rectangle(this.objectVo.x,this.objectVo.y,this.objectVo.width,this.objectVo.height);
         var _loc3_:Vector.<RigidBody> = Map.getIns().FloorBodys.concat();
         _loc6_ = _loc3_.length - 1;
         while(_loc6_ >= 0)
         {
            _loc5_ = _loc3_[_loc6_];
            if(!_loc2_.contains(_loc5_.position.x,_loc5_.position.y))
            {
               _loc3_.splice(_loc6_,1);
            }
            _loc6_--;
         }
         var _loc4_:CharEntity = param1.getComponent(CharEntity) as CharEntity;
         _loc4_.reSetFloor(_loc3_);
      }
   }
}

