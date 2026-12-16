package prefabs
{
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import prefabs.scripts.MouseTriggerEntity;
   
   public class MouseTrigger extends PrefabBasic
   {
      
      public function MouseTrigger(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         this.gameObject.mouseEnabled = this.gameObject.mouseChildren = true;
         this.gameObject.buttonMode = true;
         this.gameObject.addComponent(new MouseTriggerEntity(this.objectVo));
      }
   }
}

