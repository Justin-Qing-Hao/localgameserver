package prefabs
{
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   import prefabs.scripts.CollectPowerEntity;
   import prefabs.scripts.CountDownTimeTriggerBuffEntity;
   import prefabs.scripts.StateTimeTriggerBuffEntity;
   import prefabs.scripts.TimeBuffTriggerEntity;
   
   public class TimeBuffTrigger extends PrefabBasic
   {
      
      public function TimeBuffTrigger(param1:ObjectVO)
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
         var _loc1_:Boolean = true;
         if(this.objectVo.properties.hasOwnProperty("addBaseScript"))
         {
            _loc1_ = Boolean(this.objectVo.properties.addBaseScript);
         }
         if(_loc1_)
         {
            this.gameObject.addComponent(new TimeBuffTriggerEntity(this.objectVo));
         }
         StateTimeTriggerBuffEntity;
         CollectPowerEntity;
         CountDownTimeTriggerBuffEntity;
      }
   }
}

