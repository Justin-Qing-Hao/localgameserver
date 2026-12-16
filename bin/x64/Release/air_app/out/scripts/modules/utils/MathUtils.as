package modules.utils
{
   import flash.geom.Point;
   
   public class MathUtils
   {
      
      public function MathUtils()
      {
         super();
      }
      
      public static function twoDistance(param1:Object, param2:Object) : Number
      {
         var _loc5_:Number = param1.x - param2.x;
         var _loc4_:Number = param1.y - param2.y;
         return Math.sqrt(_loc5_ * _loc5_ + _loc4_ * _loc4_);
      }
      
      public static function twoChangeSeat(param1:Object, param2:Object) : void
      {
         var _loc3_:Point = new Point(param2.x,param2.y);
         param2.x = param1.x;
         param2.y = param1.y;
         param1.x = _loc3_.x;
         param1.y = _loc3_.y;
      }
   }
}

