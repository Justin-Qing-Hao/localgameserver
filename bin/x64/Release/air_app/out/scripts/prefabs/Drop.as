package prefabs
{
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import prefabs.scripts.DropEntity;
   
   public class Drop extends PrefabBasic
   {
      
      public function Drop(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function loadAsset() : void
      {
         super.loadAsset();
      }
      
      override protected function beforeInit() : void
      {
         super.beforeInit();
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         this.gameObject.addComponent(new DropEntity(this.objectVo));
      }
   }
}

