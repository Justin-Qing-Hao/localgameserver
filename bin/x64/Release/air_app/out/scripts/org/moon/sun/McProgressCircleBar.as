package org.moon.sun
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   
   public class McProgressCircleBar extends McProgressBar
   {
      
      protected var mcMask:Sprite;
      
      public function McProgressCircleBar()
      {
         super();
      }
      
      override public function set progressmc(param1:MovieClip) : void
      {
         _progressmc = param1;
         mcMask = new Sprite();
         mcMask.x = _progressmc.x;
         mcMask.y = _progressmc.y;
         mcMask.rotation = -90;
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
         var _loc7_:Number = NaN;
         _loc7_ = 0;
         var _loc6_:Number = NaN;
         _loc6_ = 0;
         var _loc5_:Point = null;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc4_:Number = _progressmc.width / 2 + 10;
         var _loc1_:Number = value * 2 * 3.141592653589793;
         mcMask.graphics.clear();
         if(_loc1_ == 0)
         {
            return;
         }
         mcMask.graphics.moveTo(0,0);
         mcMask.graphics.beginFill(65280,1);
         mcMask.graphics.lineTo(_loc4_,0);
         var _loc9_:Number = 0.1;
         _loc8_ = 0;
         while(_loc8_ <= _loc1_ + _loc9_)
         {
            _loc5_ = Point.polar(_loc4_,_loc8_);
            _loc2_ = 0 + _loc5_.x;
            _loc3_ = 0 + _loc5_.y;
            mcMask.graphics.lineTo(_loc2_,_loc3_);
            if(_loc8_ >= 2 * 3.141592653589793)
            {
               mcMask.graphics.clear();
               mcMask.graphics.beginFill(65280,1);
               mcMask.graphics.drawCircle(0,0,_loc4_);
               mcMask.graphics.endFill();
            }
            _loc8_ += _loc9_;
         }
      }
   }
}

