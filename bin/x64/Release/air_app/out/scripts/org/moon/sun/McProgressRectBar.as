package org.moon.sun
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class McProgressRectBar extends McProgressBar
   {
      
      protected var mcMask:Sprite;
      
      public function McProgressRectBar()
      {
         super();
      }
      
      override public function set progressmc(param1:MovieClip) : void
      {
         _progressmc = param1;
         mcMask = new Sprite();
         mcMask.x = _progressmc.x;
         mcMask.y = _progressmc.y;
         _progressmc.parent.addChild(mcMask);
         _progressmc.mask = mcMask;
      }
      
      override public function set value(param1:Number) : void
      {
         if(param1 > 1)
         {
            param1 = 1;
         }
         else if(param1 < 0)
         {
            param1 = 0;
         }
         _value = param1;
         this.drawMask();
      }
      
      protected function drawMask() : void
      {
         var _loc1_:Number = value * _progressmc.width;
         mcMask.graphics.clear();
         if(_loc1_ == 0)
         {
            return;
         }
         mcMask.graphics.beginFill(65280,1);
         mcMask.graphics.drawRect(-1,-1,_loc1_ + 2,_progressmc.height + 2);
         mcMask.graphics.endFill();
      }
   }
}

