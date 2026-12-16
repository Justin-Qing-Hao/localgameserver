package com.wdcgame.prefabs
{
   import com.wdcgame.prefabs.scripts.GoToNextScreenEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   
   public class GoToNextScreen extends PrefabBasic
   {
      
      public function GoToNextScreen(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function beforeInit() : void
      {
         var _loc1_:Dictionary = this.objectVo.properties;
         _loc1_["body"] = true;
         _loc1_["bodyType"] = "st";
         _loc1_["active"] = true;
         _loc1_["shapeType"] = "Polygon";
         if(_loc1_.hasOwnProperty("whoTriggerTag") == false)
         {
            _loc1_["whoTriggerTag"] = "player";
         }
         _loc1_["deleteAfterEnter"] = true;
         super.beforeInit();
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         rigidBody.collisionGroup = 2;
         rigidBody.setSensor(true,268435456,2);
         gameObject.addComponent(new GoToNextScreenEntity(this.objectVo));
      }
   }
}

