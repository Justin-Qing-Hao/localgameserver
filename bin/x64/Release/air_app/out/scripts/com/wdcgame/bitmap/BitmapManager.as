package com.wdcgame.bitmap
{
   import flash.display.*;
   import flash.geom.*;
   
   public class BitmapManager
   {
      
      public function BitmapManager()
      {
         super();
      }
      
      public static function resizeBitmapData(param1:BitmapData, param2:Number) : BitmapData
      {
         var _loc5_:BitmapData = new BitmapData(Math.round(param1.width * param2),Math.round(param1.height * param2),true,0);
         var _loc3_:Matrix = new Matrix(_loc5_.width / param1.width,0,0,_loc5_.height / param1.height,0,0);
         var _loc4_:ColorTransform = new ColorTransform();
         _loc5_.draw(param1,_loc3_,_loc4_,null,null,true);
         return _loc5_;
      }
      
      public static function resampleBitmapData(param1:BitmapData, param2:Number) : BitmapData
      {
         var _loc3_:BitmapData = null;
         var _loc4_:Number = NaN;
         if(param2 >= 1)
         {
            return resizeBitmapData(param1,param2);
         }
         _loc3_ = param1.clone();
         _loc4_ = 1;
         do
         {
            if(param2 < 0.5 * _loc4_)
            {
               _loc3_ = resizeBitmapData(_loc3_,0.5);
               _loc4_ = 0.5 * _loc4_;
            }
            else
            {
               _loc3_ = resizeBitmapData(_loc3_,param2 / _loc4_);
               _loc4_ = param2;
            }
         }
         while(_loc4_ != param2);
         return _loc3_;
      }
      
      public static function reduceBitmapData(param1:BitmapData, param2:Number) : BitmapData
      {
         var _loc4_:BitmapData = new BitmapData(Math.round(param1.width * param2),Math.round(param1.height * param2));
         var _loc3_:Matrix = new Matrix(_loc4_.width / param1.width,0,0,_loc4_.height / param1.height,0,0);
         _loc4_.draw(param1,_loc3_);
         return _loc4_;
      }
   }
}

