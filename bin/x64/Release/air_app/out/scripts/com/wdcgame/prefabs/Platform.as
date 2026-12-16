package com.wdcgame.prefabs
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.managers.ItemModelManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.DungeonItemVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.prefabs.scripts.PlatformEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.StringUtil;
   import prefabs.scripts.LoopPlatformEntity;
   
   public class Platform extends PrefabBasic
   {
      
      public function Platform(param1:ObjectVO)
      {
         if(!param1.properties.hasOwnProperty("collisionGroup"))
         {
            param1.properties["collisionGroup"] = 256;
         }
         if(!param1.properties.hasOwnProperty("bodyType") || StringUtil.isWhitespace(param1.properties["bodyType"]))
         {
            param1.properties["bodyType"] = "kc";
         }
         super(param1);
      }
      
      override protected function beforeInit() : void
      {
         if(this.objectVo.properties.hasOwnProperty("itemId"))
         {
            this.objectVo.properties.bres = getAssetUrl();
         }
         if(this.objectVo.properties.hasOwnProperty("dres"))
         {
            this.objectVo.properties.dres = getAssetUrl();
         }
         super.beforeInit();
      }
      
      override protected function getAssetUrl() : String
      {
         var _loc4_:String = null;
         var _loc1_:DungeonItemVO = null;
         var _loc2_:ResourceVO = null;
         var _loc3_:int = int(this.objectVo.properties["itemId"]);
         if(_loc3_ > 0)
         {
            _loc1_ = ItemModelManager.getIns().getDunItemById(_loc3_);
            if(!_loc1_)
            {
               throw new NullError("DungeonItem 找不到=" + _loc3_);
            }
            _loc2_ = ResourceManager.getIns().getResourceByID(_loc1_.resourceId);
            _loc4_ = _loc2_.getItemURL();
            _resvo = _loc2_;
         }
         return _loc4_;
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         var _loc1_:GameObject = this.gameObject;
         _loc1_.tag = "platform";
         LoopPlatformEntity;
         _loc1_.addComponent(new PlatformEntity(objectVo));
      }
   }
}

