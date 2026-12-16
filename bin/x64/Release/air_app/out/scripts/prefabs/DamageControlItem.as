package prefabs
{
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import prefabs.scripts.DamageControlItemHander;
   
   public class DamageControlItem extends PrefabBasic
   {
      
      public function DamageControlItem(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function endInit() : void
      {
         super.endInit();
         this.gameObject.addComponent(new DamageControlItemHander(this.objectVo));
      }
   }
}

