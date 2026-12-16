package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.events.MouseEvent;
   import models.vo.module.ItemVoManager;
   import org.moon.TipsManager;
   
   public class TipEntity extends ComponentBase
   {
      
      private var objectVo:ObjectVO;
      
      public function TipEntity(param1:ObjectVO)
      {
         super();
         this.objectVo = param1;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.Display.graphics.beginFill(65280,0);
         this.Display.graphics.drawRect(-this.objectVo.width / 2,-this.objectVo.height / 2,this.objectVo.width,this.objectVo.height);
         this.Display.graphics.endFill();
         this.Display.addEventListener("mouseOver",this.onMouseOver);
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:String = ItemVoManager.getIns().getTipsContentById(this.objectVo.properties.tipId);
         TipsManager.getIns().showSimple(_loc2_,this.Display);
      }
   }
}

