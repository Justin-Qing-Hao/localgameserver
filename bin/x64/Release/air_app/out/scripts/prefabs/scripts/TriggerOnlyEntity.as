package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   
   public class TriggerOnlyEntity extends ComponentBase
   {
      
      public function TriggerOnlyEntity()
      {
         super();
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         var _loc2_:TriggerEntity = this.gameObject.getComponent(TriggerEntity) as TriggerEntity;
         if(_loc2_)
         {
            _loc2_.TriggerEnter();
         }
      }
   }
}

