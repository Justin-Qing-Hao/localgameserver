package com.wdcgame.utils
{
   import com.wdcgame.engine.display.FrameData;
   import flash.display.FrameLabel;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   
   public class McUtils
   {
      
      public function McUtils()
      {
         super();
      }
      
      public static function getFrameData(param1:MovieClip) : Vector.<FrameData>
      {
         var _loc3_:FrameData = null;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:FrameLabel = null;
         var _loc5_:Rectangle = null;
         var _loc2_:FrameData = null;
         var _loc8_:int = 0;
         param1.currentLabels;
         var _loc4_:Vector.<FrameData> = new Vector.<FrameData>();
         _loc7_ = 0;
         while(_loc7_ < param1.totalFrames)
         {
            _loc3_ = new FrameData();
            _loc3_.frame = _loc7_ + 1;
            _loc3_.totalFrame = param1.totalFrames;
            _loc4_.push(_loc3_);
            _loc7_++;
         }
         _loc9_ = 0;
         while(_loc9_ < param1.currentLabels.length)
         {
            _loc6_ = param1.currentLabels[_loc9_];
            _loc3_ = _loc4_[_loc6_.frame - 1];
            _loc3_.frame = _loc6_.frame;
            _loc3_.name = _loc6_.name;
            param1.gotoAndStop(_loc6_.frame);
            _loc5_ = param1.getBounds(param1);
            _loc3_.bounds = _loc5_;
            _loc9_++;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc8_];
            if(_loc3_.bounds == null)
            {
               _loc3_.parent = _loc2_;
            }
            if(_loc3_.bounds)
            {
               _loc2_ = _loc3_;
            }
            _loc8_++;
         }
         return _loc4_;
      }
   }
}

