package com.wdcgame.prefabs
{
   import com.wdcgame.prefabs.scripts.GroundEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   
   public class Ground extends PrefabBasic
   {
      
      public function Ground(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function beforeInit() : void
      {
         var _loc1_:Dictionary = this.objectVo.properties;
         _loc1_["body"] = true;
         if(_loc1_.hasOwnProperty("shapeType") == false)
         {
            _loc1_["shapeType"] = "Polygon";
         }
         if(_loc1_.hasOwnProperty("active") == false)
         {
            _loc1_["active"] = false;
         }
         if(_loc1_.hasOwnProperty("CollisionGroup"))
         {
            _loc1_["collisionGroup"] = _loc1_.CollisionGroup;
            _loc1_["sensorGroup"] = _loc1_.CollisionGroup;
         }
         else
         {
            _loc1_["collisionGroup"] = 256;
            _loc1_["sensorGroup"] = 256;
         }
         super.beforeInit();
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         this.gameObject.addComponent(new GroundEntity(this.objectVo));
      }
      
      override protected function endInit() : void
      {
         super.endInit();
         this.gameObject.AfterInit();
      }
   }
}

