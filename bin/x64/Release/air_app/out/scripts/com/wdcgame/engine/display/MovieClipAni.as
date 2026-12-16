package com.wdcgame.engine.display
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   public class MovieClipAni
   {
      
      private var _display:MovieClip;
      
      private var _onComplete:Function;
      
      private var _isComplete:Boolean;
      
      public function MovieClipAni(param1:Class, param2:Boolean = false, param3:Function = null)
      {
         super();
         _onComplete = param3;
         _display = new param1();
         _display.cacheAsBitmap = true;
         _display.mouseEnabled = _display.mouseChildren = false;
         if(param2 == false)
         {
            _display.addEventListener("enterFrame",one);
         }
      }
      
      public function Play() : void
      {
         if(this._display)
         {
            this._display.gotoAndPlay(1);
         }
      }
      
      public function Stop() : void
      {
         if(this._display)
         {
            this._display.stop();
         }
      }
      
      public function get isComplete() : Boolean
      {
         return this._isComplete;
      }
      
      private function one(param1:Event) : void
      {
         if(_display.currentFrame >= _display.totalFrames)
         {
            _display.removeEventListener("enterFrame",one);
            this._isComplete = true;
            if(_onComplete != null)
            {
               _onComplete.call();
            }
            destroy();
         }
      }
      
      public function destroy() : void
      {
         _display.stop();
         if(_display.parent && _display.parent.contains(_display))
         {
            _display.parent.removeChild(_display);
         }
      }
      
      public function get display() : MovieClip
      {
         return _display;
      }
   }
}

