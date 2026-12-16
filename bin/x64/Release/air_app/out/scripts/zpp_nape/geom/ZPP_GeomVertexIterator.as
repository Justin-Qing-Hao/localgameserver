package zpp_nape.geom
{
   import nape.geom.GeomVertexIterator;
   
   public class ZPP_GeomVertexIterator
   {
      
      public static var zpp_pool:ZPP_GeomVertexIterator = null;
      
      public var start:ZPP_GeomVert = null;
      
      public var ptr:ZPP_GeomVert = null;
      
      public var outer:GeomVertexIterator = null;
      
      public var next:ZPP_GeomVertexIterator = null;
      
      public var forward:Boolean = false;
      
      public var first:Boolean = false;
      
      public function ZPP_GeomVertexIterator()
      {
         outer = new GeomVertexIterator();
      }
      
      public static function get(param1:ZPP_GeomVert, param2:Boolean) : GeomVertexIterator
      {
         var _loc3_:* = null as ZPP_GeomVertexIterator;
         if(ZPP_GeomVertexIterator.zpp_pool == null)
         {
            _loc3_ = new ZPP_GeomVertexIterator();
         }
         else
         {
            _loc3_ = ZPP_GeomVertexIterator.zpp_pool;
            ZPP_GeomVertexIterator.zpp_pool = _loc3_.next;
            _loc3_.next = null;
         }
         null;
         _loc3_.outer.zpp_inner = _loc3_;
         _loc3_.ptr = param1;
         _loc3_.forward = param2;
         _loc3_.start = param1;
         _loc3_.first = param1 != null;
         return _loc3_.outer;
      }
   }
}

