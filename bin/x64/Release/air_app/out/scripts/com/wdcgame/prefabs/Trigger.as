package com.wdcgame.prefabs
{
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class Trigger extends PrefabBasic
   {
      
      public function Trigger(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         rigidBody.collisionGroup = 2;
         if(this.objectVo.properties.hasOwnProperty("whoTriggerIds"))
         {
            rigidBody.setSensor(true,256,128);
         }
         else
         {
            rigidBody.setSensor(true,268435456,2);
         }
         gameObject.addComponent(new TriggerEntity(this.objectVo));
      }
   }
}

