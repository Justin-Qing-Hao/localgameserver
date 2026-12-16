package prefabs
{
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import prefabs.scripts.Stay16_3aEntity;
   
   public class Stay16_3a extends PrefabBasic
   {
      
      public function Stay16_3a(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         rigidBody.collisionGroup = 2;
         rigidBody.setSensor(true,268435456,2);
         gameObject.addComponent(new Stay16_3aEntity(this.objectVo));
      }
   }
}

