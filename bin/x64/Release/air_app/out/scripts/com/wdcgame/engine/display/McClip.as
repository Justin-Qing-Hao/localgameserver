package com.wdcgame.engine.display
{
   import com.wdcgame.engine.animation.AnimationClip;
   import flash.display.MovieClip;
   
   public class McClip extends AnimationClip
   {
      
      private var _display:MovieClip;
      
      public function McClip(param1:Class)
      {
         _display = new param1();
         _display.cacheAsBitmap = true;
         addChild(_display);
         super();
      }
      
      public function get display() : MovieClip
      {
         return _display;
      }
      
      override protected function init() : void
      {
         super.init();
         _totalFrames = this._display.totalFrames;
      }
      
      override protected function render() : void
      {
         super.render();
         _display.gotoAndStop(currentFrame + 1);
      }
      
      override public function GotoAndStop(param1:int) : void
      {
         super.GotoAndStop(param1);
         _display.gotoAndStop(param1);
      }
      
      override public function GotoAndPlay(param1:int) : void
      {
         super.GotoAndPlay(param1);
         _display.gotoAndStop(param1);
      }
      
      override public function get totalFrame() : int
      {
         return this._totalFrames;
      }
      
      override public function Destroy() : void
      {
         if(this._display && this._display.parent.contains(this._display))
         {
            this._display.parent.removeChild(this._display);
         }
         super.Destroy();
      }
   }
}

