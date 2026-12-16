package viewers.component
{
   import flash.display.MovieClip;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   
   public class MovieClipButton extends EventDispatcher
   {
      
      public static const NO_OPEN:int = 0;
      
      public static const OPEN:int = 1;
      
      public static const PASS:int = 2;
      
      private var mc:MovieClip;
      
      private var _firstCanEnter:Boolean;
      
      private var _visible:Boolean;
      
      private var _isBestHeight:Boolean = true;
      
      private var _state:uint;
      
      public function MovieClipButton(param1:MovieClip, param2:Boolean = true)
      {
         super();
         param1.mouseChildren = false;
         param1.buttonMode = true;
         param1.stop();
         param1.cacheAsBitmap = true;
         this.mc = param1;
         param1.addEventListener("mouseOver",onMouserOver);
         param1.addEventListener("mouseOut",onMouserOut);
         param1.addEventListener("click",onClick);
      }
      
      public function get display() : MovieClip
      {
         return mc;
      }
      
      public function setState(param1:uint) : void
      {
         this._state = param1;
         onMouserOut(null);
      }
      
      public function get visible() : Boolean
      {
         return _visible;
      }
      
      public function set visible(param1:Boolean) : void
      {
         _visible = param1;
         mc.visible = param1;
      }
      
      public function get isBestHeight() : Boolean
      {
         return _isBestHeight;
      }
      
      public function set isBestHeight(param1:Boolean) : void
      {
         _isBestHeight = param1;
      }
      
      public function getBattleID() : int
      {
         return int(this.mc.name.substr(1));
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         dispatchEvent(param1);
      }
      
      protected function onMouserOver(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = null;
         mc.gotoAndStop(getOverFrame());
         if(mc.parent && isBestHeight)
         {
            _loc2_ = mc.parent as MovieClip;
            _loc2_.setChildIndex(mc,_loc2_.numChildren - 1);
         }
         dispatchEvent(param1);
      }
      
      private function getOverFrame() : int
      {
         var _loc1_:int = 1;
         switch(int(_state))
         {
            case 0:
               _loc1_ = 1;
               break;
            case 1:
               _loc1_ = 3;
               break;
            case 2:
               _loc1_ = 3;
         }
         return _loc1_;
      }
      
      private function getOutFrame() : int
      {
         var _loc1_:int = 1;
         switch(int(_state))
         {
            case 0:
               _loc1_ = 1;
               break;
            case 1:
               _loc1_ = 2;
               break;
            case 2:
               _loc1_ = 5;
         }
         return _loc1_;
      }
      
      protected function onMouserOut(param1:MouseEvent) : void
      {
         mc.gotoAndStop(getOutFrame());
      }
      
      public function enabled(param1:Boolean) : void
      {
         mc.mouseEnabled = param1;
         if(param1)
         {
         }
      }
      
      public function destroy() : void
      {
         if(mc)
         {
            mc.removeEventListener("mouseOver",onMouserOver);
            mc.removeEventListener("mouseOut",onMouserOut);
            mc.removeEventListener("click",onClick);
         }
      }
      
      public function getTownID() : int
      {
         if(this.mc.name.indexOf("st") > -1)
         {
            return int(this.mc.name.substr(2));
         }
         return -1;
      }
   }
}

