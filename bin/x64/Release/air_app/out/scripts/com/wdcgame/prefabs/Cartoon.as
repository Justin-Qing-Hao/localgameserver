package com.wdcgame.prefabs
{
   import com.wdcgame.prefabs.scripts.CartoonEntity;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class Cartoon extends PrefabBasic
   {
      
      public function Cartoon(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         this.gameObject.addComponent(new CartoonEntity(this.objectVo));
      }
   }
}

