package prefabs
{
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   import prefabs.scripts.DelTimeBuffRandomPos1;
   import prefabs.scripts.DelTimeBuffTriggerEntity;
   
   public class DelTimeBuffTrigger extends PrefabBasic
   {
      
      public function DelTimeBuffTrigger(param1:ObjectVO)
      {
         var _loc2_:Dictionary = param1.properties;
         _loc2_["active"] = true;
         _loc2_["body"] = true;
         _loc2_["bodyType"] = "kc";
         super(param1);
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         rigidBody.collisionGroup = 2;
         rigidBody.setSensor(true,268435456,-1);
         this.gameObject.addComponent(new DelTimeBuffTriggerEntity(this.objectVo));
         DelTimeBuffRandomPos1;
      }
   }
}

