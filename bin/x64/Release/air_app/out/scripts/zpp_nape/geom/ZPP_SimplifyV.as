package zpp_nape.geom
{
   public class ZPP_SimplifyV
   {
      
      public static var zpp_pool:ZPP_SimplifyV = null;
      
      public var y:Number = 0;
      
      public var x:Number = 0;
      
      public var prev:ZPP_SimplifyV = null;
      
      public var next:ZPP_SimplifyV = null;
      
      public var forced:Boolean = false;
      
      public var flag:Boolean = false;
      
      public function ZPP_SimplifyV()
      {
      }
      
      public static function get(param1:ZPP_GeomVert) : ZPP_SimplifyV
      {
         var _loc2_:* = null as ZPP_SimplifyV;
         if(ZPP_SimplifyV.zpp_pool == null)
         {
            _loc2_ = new ZPP_SimplifyV();
         }
         else
         {
            _loc2_ = ZPP_SimplifyV.zpp_pool;
            ZPP_SimplifyV.zpp_pool = _loc2_.next;
            _loc2_.next = null;
         }
         null;
         _loc2_.x = param1.x;
         _loc2_.y = param1.y;
         _loc2_.flag = false;
         return _loc2_;
      }
   }
}

