package prefabs.scripts
{
   import com.wdcgame.engine.animation.MovieClipAnimator;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.display.MovieClip;
   import org.puremvc.as3.interfaces.IMediator;
   import viewers.container.layers.BattleTopLayer;
   
   public class FuHitProgress extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var mc:MovieClip;
      
      public function FuHitProgress()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = this.gameObject.objectVo;
         var _loc1_:MovieClipAnimator = this.gameObject.getComponent(MovieClipAnimator) as MovieClipAnimator;
         mc = _loc1_.dict[""].display;
         mc.mcMask.scaleX = 0;
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         var _loc3_:IMediator = ApplicationFacade.getInstance().retrieveMediator("UIBattleTopLayer");
         var _loc2_:BattleTopLayer = _loc3_.getViewComponent() as BattleTopLayer;
         if(_loc2_ && _loc2_.hitCombox)
         {
            mc.mcMask.scaleX = _loc2_.hitCombox.timePer;
         }
         if(mc.mcMask.scaleX <= 0)
         {
            mc.visible = false;
         }
         else
         {
            mc.visible = true;
         }
      }
   }
}

