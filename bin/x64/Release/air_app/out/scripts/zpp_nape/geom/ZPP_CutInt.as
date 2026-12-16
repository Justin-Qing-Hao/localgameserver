package zpp_nape.geom
{
   public class ZPP_CutInt
   {
      
      public static var zpp_pool:ZPP_CutInt = null;
      
      public var virtualint:Boolean = false;
      
      public var vertex:Boolean = false;
      
      public var time:Number = 0;
      
      public var start:ZPP_GeomVert = null;
      
      public var path1:ZPP_CutVert = null;
      
      public var path0:ZPP_CutVert = null;
      
      public var next:ZPP_CutInt = null;
      
      public var end:ZPP_GeomVert = null;
      
      public function ZPP_CutInt()
      {
      }
      
      public static function get(param1:Number, param2:ZPP_GeomVert = undefined, param3:ZPP_GeomVert = undefined, param4:ZPP_CutVert = undefined, param5:ZPP_CutVert = undefined, param6:Boolean = false, param7:Boolean = false) : ZPP_CutInt
      {
         var _loc8_:* = null as ZPP_CutInt;
         if(ZPP_CutInt.zpp_pool == null)
         {
            _loc8_ = new ZPP_CutInt();
         }
         else
         {
            _loc8_ = ZPP_CutInt.zpp_pool;
            ZPP_CutInt.zpp_pool = _loc8_.next;
            _loc8_.next = null;
         }
         null;
         _loc8_.virtualint = param6;
         _loc8_.end = param2;
         _loc8_.start = param3;
         _loc8_.path0 = param4;
         _loc8_.path1 = param5;
         _loc8_.time = param1;
         _loc8_.vertex = param7;
         return _loc8_;
      }
   }
}

