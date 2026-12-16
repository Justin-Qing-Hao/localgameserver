package prefabs
{
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import prefabs.scripts.WindEntity;
   
   public class Wind extends PrefabBasic
   {
      
      public function Wind(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         rigidBody.collisionGroup = 2;
         rigidBody.setSensor(true,268435456,-1);
         this.gameObject.addComponent(new WindEntity(this.objectVo));
         var _loc1_:Boolean = this.checkVisibleSkin();
         if(_loc1_)
         {
            this.gameObject.visible = false;
         }
      }
   }
}

