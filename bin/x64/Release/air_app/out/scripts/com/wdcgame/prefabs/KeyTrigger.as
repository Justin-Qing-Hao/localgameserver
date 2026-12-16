package com.wdcgame.prefabs
{
   import com.wdcgame.prefabs.scripts.KeyTriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   
   public class KeyTrigger extends PrefabBasic
   {
      
      public function KeyTrigger(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function beforeInit() : void
      {
         super.beforeInit();
         var _loc1_:Dictionary = this.objectVo.properties;
         _loc1_["collisionGroup"] = 268435456;
         _loc1_["collisionMask"] = 0;
         _loc1_["sensorGroup"] = 268435456;
         if(_loc1_.hasOwnProperty("pressTime") == false)
         {
            _loc1_["pressTime"] = 0;
         }
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         this.rigidBody.setSensor(true,this.objectVo.properties["sensorGroup"],2);
         this.gameObject.addComponent(new KeyTriggerEntity(this.objectVo));
      }
   }
}

