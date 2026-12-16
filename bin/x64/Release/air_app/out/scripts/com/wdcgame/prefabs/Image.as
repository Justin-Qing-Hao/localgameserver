package com.wdcgame.prefabs
{
   import com.wdcgame.prefabs.scripts.ImageEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import models.managers.UserModelManager;
   
   public class Image extends PrefabBasic
   {
      
      public function Image(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function endInit() : void
      {
         super.endInit();
         if(this.objectVo.properties.hasOwnProperty("show_level"))
         {
            if(UserModelManager.getIns().playerUserVo1.level < this.objectVo.properties.show_level)
            {
               this.gameObject.Destroy();
            }
         }
         if(this.objectVo.properties.hasOwnProperty("mouseEnabled"))
         {
            this.gameObject.mouseEnabled = this.gameObject.mouseChildren = this.objectVo.properties.mouseEnabled;
         }
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         this.gameObject.addComponent(new ImageEntity());
      }
   }
}

