package nape.dynamics
{
   import zpp_nape.util.ZPP_ArbiterList;
   
   public final class ArbiterIterator
   {
      
      public static var zpp_pool:ArbiterIterator = null;
      
      public var zpp_next:ArbiterIterator = null;
      
      public var zpp_inner:ArbiterList = null;
      
      public var zpp_i:int = 0;
      
      public var zpp_critical:Boolean = false;
      
      public function ArbiterIterator()
      {
      }
      
      public static function get(param1:ArbiterList) : ArbiterIterator
      {
         var _loc2_:* = null as ArbiterIterator;
         var _loc3_:* = null as ArbiterIterator;
         if(ArbiterIterator.zpp_pool == null)
         {
            ZPP_ArbiterList.§internal§ = true;
            _loc3_ = new ArbiterIterator();
            ZPP_ArbiterList.§internal§ = false;
            _loc2_ = _loc3_;
         }
         else
         {
            _loc3_ = ArbiterIterator.zpp_pool;
            ArbiterIterator.zpp_pool = _loc3_.zpp_next;
            _loc2_ = _loc3_;
         }
         _loc2_.zpp_i = 0;
         _loc2_.zpp_inner = param1;
         _loc2_.zpp_critical = false;
         return _loc2_;
      }
      
      public function next() : Arbiter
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
         var _loc1_:int = zpp_inner.zpp_gl();
         zpp_critical = true;
         if(zpp_i < _loc1_)
         {
            return true;
         }
         zpp_next = ArbiterIterator.zpp_pool;
         ArbiterIterator.zpp_pool = this;
         zpp_inner = null;
         return false;
      }
   }
}

