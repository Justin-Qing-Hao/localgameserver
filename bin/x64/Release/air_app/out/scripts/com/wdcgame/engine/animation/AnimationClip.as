package com.wdcgame.engine.animation
{
   import flash.display.Shape;
   import flash.display.Sprite;
   
   public class AnimationClip extends Sprite implements IAniClip, IAnimatable
   {
      
      private var _totalTime:Number;
      
      private var _playing:Boolean = true;
      
      private var _fps:int = 30;
      
      private var _perTime:Number;
      
      private var _currentTime:Number = 0;
      
      private var _currentFrame:int;
      
      private var _prevFrame:int = -1;
      
      private var _loop:int = 0;
      
      private var _isComplete:Boolean;
      
      private var _hasR:Boolean;
      
      protected var _totalFrames:int;
      
      public function AnimationClip(param1:int = 30)
      {
         super();
         this.Fps = param1;
         init();
      }
      
      public function Debug() : void
      {
         var _loc2_:int = 10;
         var _loc1_:Shape = new Shape();
         _loc1_.graphics.beginFill(16711680);
         _loc1_.graphics.drawCircle(0,0,_loc2_ / 2);
         _loc1_.graphics.endFill();
         addChild(_loc1_);
      }
      
      protected function init() : void
      {
      }
      
      public function get totalFrames() : int
      {
         return _totalFrames;
      }
      
      public function GotoAndPlay(param1:int) : void
      {
         _currentTime = param1 * _perTime;
      }
      
      public function GotoAndStop(param1:int) : void
      {
      }
      
      public function Pause() : void
      {
         _playing = false;
      }
      
      public function Play() : void
      {
         _currentTime = 0;
         _currentFrame = 0;
         _prevFrame = -1;
         _playing = true;
         _isComplete = false;
         render();
      }
      
      public function Stop() : void
      {
         _playing = false;
      }
      
      public function Resume() : void
      {
         _playing = true;
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(!_playing)
         {
            return;
         }
         _currentFrame = Math.round(_currentTime / _perTime);
         if(_currentFrame >= _totalFrames)
         {
            _currentFrame = _totalFrames - 1;
            if(loop == 1)
            {
               _currentTime = 0;
               _currentFrame = 0;
            }
            else
            {
               if(loop != 2)
               {
                  _isComplete = true;
                  Stop();
                  return;
               }
               _currentFrame = _totalFrames - 1;
            }
         }
         if(loop == 0)
         {
         }
         if(_currentFrame != _prevFrame)
         {
            render();
            _prevFrame = _currentFrame;
         }
         _currentTime += param1;
      }
      
      public function Destroy() : void
      {
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
      }
      
      public function set Fps(param1:int) : void
      {
         _fps = param1;
         if(_fps == 0)
         {
            throw new Error("fps=0");
         }
         _perTime = 1 / _fps * 1;
      }
      
      public function get Fps() : int
      {
         return _fps;
      }
      
      protected function render() : void
      {
      }
      
      public function get loop() : int
      {
         return _loop;
      }
      
      public function set loop(param1:int) : void
      {
         _loop = param1;
      }
      
      public function get currentFrame() : int
      {
         return _currentFrame;
      }
      
      public function get totalFrame() : int
      {
         return 0;
      }
      
      public function get isComplete() : Boolean
      {
         return _isComplete;
      }
      
      public function get currentTime() : Number
      {
         return _currentTime;
      }
      
      public function get totalTime() : Number
      {
         return _totalTime;
      }
      
      public function set totalTime(param1:Number) : void
      {
         _totalTime = param1;
      }
      
      public function Clear() : void
      {
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
      }
      
      public function set smoothing(param1:Boolean) : void
      {
      }
   }
}

