package nape.phys
{
   import zpp_nape.util.ZPP_InteractorList;
   
   public final class InteractorIterator
   {
      
      public static var zpp_pool:InteractorIterator = null;
      
      public var zpp_next:InteractorIterator = null;
      
      public var zpp_inner:InteractorList = null;
      
      public var zpp_i:int = 0;
      
      public var zpp_critical:Boolean = false;
      
      public function InteractorIterator()
      {
      }
      
      public static function get(param1:InteractorList) : InteractorIterator
      {
         var _loc2_:* = null as InteractorIterator;
         var _loc3_:* = null as InteractorIterator;
         if(InteractorIterator.zpp_pool == null)
         {
            ZPP_InteractorList.§internal§ = true;
            _loc3_ = new InteractorIterator();
            ZPP_InteractorList.§internal§ = false;
            _loc2_ = _loc3_;
         }
         else
         {
            _loc3_ = InteractorIterator.zpp_pool;
            InteractorIterator.zpp_pool = _loc3_.zpp_next;
            _loc2_ = _loc3_;
         }
         _loc2_.zpp_i = 0;
         _loc2_.zpp_inner = param1;
         _loc2_.zpp_critical = false;
         return _loc2_;
      }
      
      public function next() : Interactor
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
         var _loc2_:InteractorList = zpp_inner;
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
         zpp_next = InteractorIterator.zpp_pool;
         InteractorIterator.zpp_pool = this;
         zpp_inner = null;
         return false;
      }
   }
}

