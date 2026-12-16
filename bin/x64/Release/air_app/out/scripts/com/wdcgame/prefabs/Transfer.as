package com.wdcgame.prefabs
{
   import com.wdcgame.prefabs.scripts.TransferEntity;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class Transfer extends PrefabBasic
   {
      
      public function Transfer(param1:ObjectVO)
      {
         var _loc3_:Array = null;
         var _loc2_:Number = NaN;
         var _loc4_:int = 0;
         if(param1.properties.hasOwnProperty("active") == false)
         {
            param1.properties["active"] = true;
         }
         param1.properties["body"] = true;
         param1.properties["collisionGroup"] = -1;
         if(!param1.properties.hasOwnProperty("shapeType"))
         {
            param1.properties["shapeType"] = "Polygon";
         }
         if(param1.properties.hasOwnProperty("noCollisionGropu"))
         {
            _loc3_ = String(param1.properties.noCollisionGropu).split(";");
            _loc2_ = 1;
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc2_ |= Number(_loc3_[_loc4_]);
               _loc4_++;
            }
            param1.properties["collisionMask"] = ~_loc2_;
         }
         param1.properties["bodyType"] = "st";
         super(param1);
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         if(this.objectVo.properties.hasOwnProperty("howEnter_key"))
         {
            objectVo.properties["sensorGroup"] = true;
            this.rigidBody.setSensor(true,this.rigidBody.collisionGroup,this.rigidBody.collisionMask);
         }
         this.gameObject.addComponent(new TransferEntity(this.objectVo));
      }
   }
}

