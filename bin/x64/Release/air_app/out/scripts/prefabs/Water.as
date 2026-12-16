package prefabs
{
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import prefabs.scripts.WaterEntity;
   
   public class Water extends PrefabBasic
   {
      
      public function Water(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         this.gameObject.addComponent(new WaterEntity(this.objectVo));
         this.gameObject.updateEnabled = false;
      }
   }
}

