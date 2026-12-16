package prefabs
{
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import prefabs.scripts.WeatherTriggerEntity;
   
   public class WeatherTrigger extends PrefabBasic
   {
      
      public function WeatherTrigger(param1:ObjectVO)
      {
         param1.properties["body"] = true;
         param1.properties["active"] = true;
         param1.properties["shapeType"] = "Polygon";
         super(param1);
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         rigidBody.collisionGroup = 2;
         rigidBody.setSensor(true,268435456,-1);
         this.gameObject.addComponent(new WeatherTriggerEntity(this.objectVo));
         this.gameObject.updateEnabled = false;
      }
   }
}

