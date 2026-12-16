package prefabs
{
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import prefabs.scripts.BuffBuyEntity;
   
   public class BuffBuy extends PrefabBasic
   {
      
      public function BuffBuy(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         this.gameObject.addComponent(new BuffBuyEntity());
      }
   }
}

