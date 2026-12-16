package com.wdcgame.prefabs
{
   import com.wdcgame.prefabs.scripts.GoNextScreenTriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   
   public class GoNextScreenTrigger extends PrefabBasic
   {
      
      public function GoNextScreenTrigger(param1:ObjectVO)
      {
         var _loc2_:Dictionary = param1.properties;
         _loc2_["body"] = true;
         _loc2_["bodyType"] = "st";
         _loc2_["active"] = true;
         _loc2_["shapeType"] = "Polygon";
         super(param1);
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         rigidBody.collisionGroup = 2;
         rigidBody.setSensor(true,268435456,2);
         gameObject.addComponent(new GoNextScreenTriggerEntity(this.objectVo));
      }
   }
}

