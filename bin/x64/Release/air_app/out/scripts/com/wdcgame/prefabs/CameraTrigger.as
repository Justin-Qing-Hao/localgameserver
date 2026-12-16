package com.wdcgame.prefabs
{
   import com.wdcgame.prefabs.scripts.CameraTriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   
   public class CameraTrigger extends PrefabBasic
   {
      
      public function CameraTrigger(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function beforeInit() : void
      {
         var _loc1_:Dictionary = objectVo.properties;
         if(_loc1_.hasOwnProperty("zoom") == false)
         {
            _loc1_["zoom"] = 1;
         }
         _loc1_["body"] = true;
         _loc1_["shapeType"] = "Polygon";
         _loc1_["active"] = true;
         _loc1_["collisionGroup"] = 268435456;
         _loc1_["staticFriction"] = _loc1_["dynamicFriction"] = 0;
         _loc1_["sensorGroup"] = _loc1_["collisionGroup"];
         if(_loc1_.hasOwnProperty("whoTriggerTag") == false)
         {
            _loc1_["whoTriggerTag"] = "player";
         }
         super.beforeInit();
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         var _loc1_:Dictionary = objectVo.properties;
         rigidBody.setSensor(true,_loc1_["sensorGroup"],-1);
         this.gameObject.addComponent(new CameraTriggerEntity(this.objectVo));
      }
   }
}

