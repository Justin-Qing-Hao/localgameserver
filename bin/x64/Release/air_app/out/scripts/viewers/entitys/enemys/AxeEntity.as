package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   
   public class AxeEntity extends ComponentBase
   {
      
      private var axeSurvivalTime:int;
      
      public function AxeEntity(param1:int)
      {
         this.axeSurvivalTime = param1;
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         GameFrame.juggler.delayCall(this.gameObject.Destroy,axeSurvivalTime);
      }
   }
}

