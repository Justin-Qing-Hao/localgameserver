package prefabs
{
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import prefabs.scripts.TipEntity;
   
   public class TipPrefab extends PrefabBasic
   {
      
      public function TipPrefab(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function endInit() : void
      {
         super.endInit();
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         this.gameObject.addComponent(new TipEntity(this.objectVo));
      }
   }
}

