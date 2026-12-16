package viewers.component
{
   import com.wdcgame.engine.display.MovieButton;
   import com.wdcgame.events.MyEvent;
   import com.wdcgame.wui.components.Component;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   
   public class SimpleRadio extends Component
   {
      
      private var _selected:Boolean;
      
      private var _sel:MovieButton;
      
      private var _nor:MovieButton;
      
      public function SimpleRadio(param1:MovieClip, param2:MovieClip, param3:DisplayObjectContainer = null, param4:Number = 0, param5:Number = 0)
      {
         super(param3,param4,param5);
         _nor = new MovieButton(param1,onC);
         _sel = new MovieButton(param2,onC);
         this.addChild(param1);
         this.addChild(param2);
         this.selected = false;
      }
      
      private function onC(param1:*) : void
      {
         dispatchEvent(new MyEvent("onSelect",this));
      }
      
      public function get selected() : Boolean
      {
         return _selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         _selected = param1;
         if(param1)
         {
            this._sel.mc.visible = true;
            this._nor.mc.visible = false;
         }
         else
         {
            this._sel.mc.visible = false;
            this._nor.mc.visible = true;
         }
      }
   }
}

