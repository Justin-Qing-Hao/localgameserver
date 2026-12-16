package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.utils.MathUtils;
   
   public class MoveEntity extends ComponentBase
   {
      
      private var _moveSpeed:Number = 0;
      
      private var _moveTime:Number = 0;
      
      private var _moveAngle:Number;
      
      private var _moveObject:GameObject;
      
      private var _destroyByTime:Number;
      
      public function MoveEntity()
      {
         super();
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         _moveObject = GameObject.FindGameObjectByName(this.gameObject.objectVo.properties.moveName);
         _moveTime = this.gameObject.objectVo.properties.moveTime;
         _moveSpeed = this.gameObject.objectVo.properties.moveSpeed;
         _moveAngle = this.gameObject.objectVo.properties.moveAngle;
         _destroyByTime = this.gameObject.objectVo.properties.destroyByTime;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this._moveTime > 0)
         {
            if(this._moveObject)
            {
               _moveObject.setPositionXY(_moveObject.Position.x + Math.cos(MathUtils.jiaoDu2Hudu(_moveAngle)) * this._moveSpeed * param1,_moveObject.Position.y + Math.sin(MathUtils.jiaoDu2Hudu(_moveAngle)) * this._moveSpeed * param1);
            }
            this._moveTime -= param1;
         }
         if(_destroyByTime > 0)
         {
            _destroyByTime -= param1;
            if(_destroyByTime < 0)
            {
               if(this.gameObject.objectVo.properties["afterDeadTriggerNames"])
               {
                  trigger();
               }
               this.gameObject.Destroy();
            }
         }
      }
      
      private function trigger() : void
      {
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc2_:GameObject = null;
         var _loc3_:Array = this.gameObject.objectVo.properties["afterDeadTriggerNames"].split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            _loc2_ = GameObject.FindGameObjectByName(_loc1_);
            if(!_loc2_)
            {
               throw new Error(_loc1_);
            }
            _loc2_.TriggerIn(this.gameObject);
            _loc4_++;
         }
      }
   }
}

