package nape.geom
{
   import zpp_nape.util.ZPP_ConvexResultList;
   
   public final class ConvexResultIterator
   {
      
      public static var zpp_pool:ConvexResultIterator = null;
      
      public var zpp_next:ConvexResultIterator = null;
      
      public var zpp_inner:ConvexResultList = null;
      
      public var zpp_i:int = 0;
      
      public var zpp_critical:Boolean = false;
      
      public function ConvexResultIterator()
      {
      }
      
      public static function get(param1:ConvexResultList) : ConvexResultIterator
      {
         var _loc2_:* = null as ConvexResultIterator;
         var _loc3_:* = null as ConvexResultIterator;
         if(ConvexResultIterator.zpp_pool == null)
         {
            ZPP_ConvexResultList.§internal§ = true;
            _loc3_ = new ConvexResultIterator();
            ZPP_ConvexResultList.§internal§ = false;
            _loc2_ = _loc3_;
         }
         else
         {
            _loc3_ = ConvexResultIterator.zpp_pool;
            ConvexResultIterator.zpp_pool = _loc3_.zpp_next;
            _loc2_ = _loc3_;
         }
         _loc2_.zpp_i = 0;
         _loc2_.zpp_inner = param1;
         _loc2_.zpp_critical = false;
         return _loc2_;
      }
      
      public function next() : ConvexResult
      {
         zpp_critical = false;
         var _temp_2:* = zpp_inner;
         var _loc1_:int;
         zpp_i = int((_loc1_ = zpp_i) + 1);
         return _temp_2.at(_loc1_);
      }
      
      public function hasNext() : Boolean
      {
         zpp_inner.zpp_inner.valmod();
         var _loc2_:ConvexResultList = zpp_inner;
         _loc2_.zpp_inner.valmod();
         if(_loc2_.zpp_inner.zip_length)
         {
            _loc2_.zpp_inner.zip_length = false;
            _loc2_.zpp_inner.user_length = _loc2_.zpp_inner.inner.length;
         }
         var _loc1_:int = _loc2_.zpp_inner.user_length;
         zpp_critical = true;
         if(zpp_i < _loc1_)
         {
            return true;
         }
         zpp_next = ConvexResultIterator.zpp_pool;
         ConvexResultIterator.zpp_pool = this;
         zpp_inner = null;
         return false;
      }
   }
}

