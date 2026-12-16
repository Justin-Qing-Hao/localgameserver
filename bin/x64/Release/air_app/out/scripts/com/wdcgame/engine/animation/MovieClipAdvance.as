package com.wdcgame.engine.animation
{
   import com.wdcgame.engine.core.GameFrame;
   import flash.display.MovieClip;
   
   public class MovieClipAdvance implements IAnimatable
   {
      
      private var _mc:MovieClip;
      
      private var loopMode:Boolean;
      
      private var onComplete:Function;
      
      public function MovieClipAdvance(param1:MovieClip, param2:Boolean = true, param3:Function = null)
      {
         super();
         this.onComplete = param3;
         this._mc = param1;
         this._mc.stop();
         this.loopMode = param2;
         GameFrame.juggler.add(this);
      }
      
      public function get mc() : MovieClip
      {
         return _mc;
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = this._mc.currentFrame + 1;
         if(_loc2_ > this._mc.totalFrames)
         {
            _loc2_ = 1;
            if(loopMode == false)
            {
               GameFrame.juggler.remove(this);
               if(this.onComplete != null)
               {
                  this.onComplete.call(null,this);
               }
               return;
            }
         }
         this._mc.gotoAndStop(_loc2_);
      }
      
      private function destroy() : void
      {
         if(this._mc)
         {
            if(this._mc.parent && this._mc.parent.contains(this._mc))
            {
               this._mc.parent.removeChild(this._mc);
            }
            this._mc.stop();
            this._mc = null;
         }
      }
   }
}

