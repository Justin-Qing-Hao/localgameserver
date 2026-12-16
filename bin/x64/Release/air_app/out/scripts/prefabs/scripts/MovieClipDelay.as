package prefabs.scripts
{
   import com.wdcgame.engine.animation.MovieClipAnimator;
   import com.wdcgame.engine.display.ComponentBase;
   
   public class MovieClipDelay extends ComponentBase
   {
      
      private var mcAnimtor:MovieClipAnimator;
      
      private var _delayTime:Number;
      
      public function MovieClipDelay()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         mcAnimtor = this.gameObject.getComponent(MovieClipAnimator) as MovieClipAnimator;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(mcAnimtor && mcAnimtor.currentFrame == 0 && isNaN(_delayTime))
         {
            _delayTime = this.gameObject.objectVo.properties["delay"];
            if(mcAnimtor)
            {
               mcAnimtor.Stop();
            }
         }
         if(isNaN(_delayTime) == false)
         {
            _delayTime -= param1;
         }
         if(_delayTime <= 0)
         {
            _delayTime = NaN;
            mcAnimtor.Resume();
         }
      }
   }
}

