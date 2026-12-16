package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Rectangle;
   
   public class DelTimeBuffRandomPos1 extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var appearTotalTime:Number;
      
      private var randomRange:Rectangle;
      
      private var stayTotalTime:Number;
      
      private var _tempAppearTotalTime:Number = 0;
      
      private var _tempStayTotalTime:Number = 0;
      
      public function DelTimeBuffRandomPos1()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = DelTimeBuffTriggerEntity(this.gameObject.getComponent(TriggerEntity)).objectVo;
         appearTotalTime = this._objectVo.properties.appearTotalTime;
         randomRange = MathUtils.fromStringToRectange(String(this._objectVo.properties.randomRange));
         stayTotalTime = this._objectVo.properties.stayTotalTime;
         this._tempAppearTotalTime = appearTotalTime;
         this.gameObject.setPosition(Vector2D.weak(-500,0));
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         if(_tempAppearTotalTime > 0)
         {
            _tempAppearTotalTime -= 1;
            if(_tempAppearTotalTime <= 0)
            {
               show();
               return;
            }
         }
         if(_tempStayTotalTime > 0)
         {
            this._tempStayTotalTime -= 1;
            if(this._tempStayTotalTime <= 0)
            {
               hide();
            }
         }
      }
      
      private function hide() : void
      {
         this._tempAppearTotalTime = appearTotalTime;
         this.gameObject.setPosition(Vector2D.weak(-500,0));
      }
      
      private function show() : void
      {
         var _loc1_:Vector2D = Vector2D.zero;
         _loc1_.x = randomRange.x + randomRange.width * GameFrame.battleModelManager.getRandom("DelTimeBuffRandomPos1");
         _loc1_.y = randomRange.y + randomRange.height * GameFrame.battleModelManager.getRandom("DelTimeBuffRandomPos1");
         this.gameObject.setPosition(_loc1_);
         this._tempStayTotalTime = stayTotalTime;
      }
   }
}

