package nape.callbacks
{
   import zpp_nape.util.ZPP_CbTypeList;
   
   public final class CbTypeIterator
   {
      
      public static var zpp_pool:CbTypeIterator = null;
      
      public var zpp_next:CbTypeIterator = null;
      
      public var zpp_inner:CbTypeList = null;
      
      public var zpp_i:int = 0;
      
      public var zpp_critical:Boolean = false;
      
      public function CbTypeIterator()
      {
      }
      
      public static function get(param1:CbTypeList) : CbTypeIterator
      {
         var _loc2_:* = null as CbTypeIterator;
         var _loc3_:* = null as CbTypeIterator;
         if(CbTypeIterator.zpp_pool == null)
         {
            ZPP_CbTypeList.§internal§ = true;
            _loc3_ = new CbTypeIterator();
            ZPP_CbTypeList.§internal§ = false;
            _loc2_ = _loc3_;
         }
         else
         {
            _loc3_ = CbTypeIterator.zpp_pool;
            CbTypeIterator.zpp_pool = _loc3_.zpp_next;
            _loc2_ = _loc3_;
         }
         _loc2_.zpp_i = 0;
         _loc2_.zpp_inner = param1;
         _loc2_.zpp_critical = false;
         return _loc2_;
      }
      
      public function next() : CbType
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
         var _loc2_:CbTypeList = zpp_inner;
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
         zpp_next = CbTypeIterator.zpp_pool;
         CbTypeIterator.zpp_pool = this;
         zpp_inner = null;
         return false;
      }
   }
}

