package prefabs
{
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   import prefabs.scripts.TriggerMapBarrierAlphaEntity;
   
   public class TriggerMapBarrierAlpha extends PrefabBasic
   {
      
      public function TriggerMapBarrierAlpha(param1:ObjectVO)
      {
         var _loc2_:Dictionary = param1.properties;
         _loc2_["active"] = true;
         _loc2_["body"] = true;
         super(param1);
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         rigidBody.collisionGroup = 2;
         rigidBody.setSensor(true,268435456,2 | 0x80);
         this.gameObject.addComponent(new TriggerMapBarrierAlphaEntity(this.objectVo));
      }
   }
}

