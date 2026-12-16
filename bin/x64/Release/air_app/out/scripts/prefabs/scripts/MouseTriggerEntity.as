package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.events.MouseEvent;
   
   public class MouseTriggerEntity extends ComponentBase
   {
      
      private var obj:ObjectVO;
      
      public function MouseTriggerEntity(param1:ObjectVO)
      {
         super();
         this.obj = param1;
         this.Display.graphics.beginFill(0,0);
         this.Display.graphics.drawRect(-param1.width / 2,-param1.height / 2,param1.width,param1.height);
         this.Display.graphics.endFill();
         this.Display.addEventListener("click",onMouseClick);
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().sendNotification("CMD_COMMAND_FROM_BATTLE",null,this.obj.properties.onMouseClick);
      }
      
      override public function Destroy() : void
      {
         super.Destroy();
         this.Display.removeEventListener("click",onMouseClick);
      }
   }
}

