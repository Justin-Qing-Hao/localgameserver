package com.wdcgame.prefabs
{
   import com.wdcgame.prefabs.scripts.ChangeScreenRangeEntity;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class ChangeScreenRange extends PrefabBasic
   {
      
      public function ChangeScreenRange(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         rigidBody.collisionGroup = 2;
         rigidBody.setSensor(true,268435456,2);
         this.gameObject.addComponent(new ChangeScreenRangeEntity(this.objectVo));
      }
   }
}

