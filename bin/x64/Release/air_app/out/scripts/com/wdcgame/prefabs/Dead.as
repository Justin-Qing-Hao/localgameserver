package com.wdcgame.prefabs
{
   import com.wdcgame.prefabs.scripts.DeadEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   
   public class Dead extends PrefabBasic
   {
      
      public function Dead(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function beforeInit() : void
      {
         if(_resvo)
         {
            if(_resvo.resourceType == 11)
            {
               this.objectVo.properties.bres = getAssetUrl();
            }
            else if(_resvo.resourceType == 31)
            {
               this.objectVo.properties.dres = getAssetUrl();
            }
         }
         else
         {
            this.gameObject.zSort = -1;
            this.gameObject.updateEnabled = false;
         }
         super.beforeInit();
         var _loc1_:Dictionary = this.objectVo.properties;
         _loc1_["body"] = true;
         _loc1_["shapeType"] = "Polygon";
         _loc1_["active"] = true;
         _loc1_["collisionGroup"] = 256;
         _loc1_["staticFriction"] = _loc1_["dynamicFriction"] = 0;
         if(_loc1_.hasOwnProperty("whoTriggerTag") == false)
         {
            _loc1_["whoTriggerTag"] = "all";
         }
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         var _loc1_:DeadEntity = new DeadEntity(this.objectVo);
         this.gameObject.addComponent(_loc1_);
      }
   }
}

