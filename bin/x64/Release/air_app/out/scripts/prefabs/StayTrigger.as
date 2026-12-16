package prefabs
{
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import prefabs.scripts.StayTriggerEntity;
   
   public class StayTrigger extends PrefabBasic
   {
      
      public function StayTrigger(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         rigidBody.collisionGroup = 2;
         rigidBody.setSensor(true,268435456,2);
         gameObject.addComponent(new StayTriggerEntity(this.objectVo));
      }
   }
}

