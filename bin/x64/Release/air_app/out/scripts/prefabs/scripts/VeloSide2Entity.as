package prefabs.scripts
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Vector2D;
   import nape.geom.Vec2;
   
   public class VeloSide2Entity extends TriggerEntity
   {
      
      private var velocity:Vector2D;
      
      private var par:GameObject;
      
      private var buffvo:BuffVO;
      
      private var rigid:RigidBody;
      
      private var _vel:Object = {};
      
      private var _gas:Array = [];
      
      public function VeloSide2Entity(param1:ObjectVO, param2:GameObject, param3:BuffVO)
      {
         this.buffvo = param3;
         this.par = param2;
         super(param1);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc1_:Array = this.objectVo.properties.velocity.split(";");
         this.velocity = new Vector2D(_loc1_[0],_loc1_[1]);
         this.rigid = this.gameObject.getComponent(RigidBody) as RigidBody;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Vec2 = null;
         var _loc2_:Vector2D = null;
         super.doInAdvance(param1);
         if(!this.buffvo)
         {
            this.gameObject.Destroy();
         }
         else if(this.buffvo && this.buffvo.Deleted)
         {
            this.gameObject.Destroy();
         }
         if(this.par && this.par.deleted == false)
         {
            this.gameObject.setPosition(this.par.Position);
         }
         _loc4_ = 0;
         while(_loc4_ < _gas.length)
         {
            if(_vel.hasOwnProperty(_gas[_loc4_].Id) == false)
            {
               _vel[_gas[_loc4_].Id] = new Vector2D();
            }
            _gas[_loc4_].AddOtherVelocity(_vel[_gas[_loc4_].Id].multiply(-1));
            _vel[_gas[_loc4_].Id].zero();
            _loc3_ = new Vec2(_gas[_loc4_].Position.x,_gas[_loc4_].Position.y);
            if(!this.deleted && this.rigid.body.contains(_loc3_))
            {
               if(_loc3_.x > this.gameObject.Position.x)
               {
                  _loc2_ = this.velocity;
                  _gas[_loc4_].AddOtherVelocity(_loc2_);
               }
               else
               {
                  _loc2_ = this.velocity.multiply(-1);
                  _gas[_loc4_].AddOtherVelocity(_loc2_);
               }
               _vel[_gas[_loc4_].Id].x = _loc2_.x;
               _vel[_gas[_loc4_].Id].y = _loc2_.y;
            }
            _loc4_++;
         }
      }
      
      override protected function whoEnter(param1:GameObject) : void
      {
         super.whoEnter(param1);
         if(param1.campId != this.par.campId)
         {
            _gas.push(param1);
         }
      }
      
      override protected function whoExit(param1:GameObject) : void
      {
      }
   }
}

