package nape.dynamics
{
   import zpp_nape.dynamics.ZPP_Contact;
   import zpp_nape.util.ZPP_ContactList;
   
   public final class ContactIterator
   {
      
      public static var zpp_pool:ContactIterator = null;
      
      public var zpp_next:ContactIterator = null;
      
      public var zpp_inner:ContactList = null;
      
      public var zpp_i:int = 0;
      
      public var zpp_critical:Boolean = false;
      
      public function ContactIterator()
      {
      }
      
      public static function get(param1:ContactList) : ContactIterator
      {
         var _loc2_:* = null as ContactIterator;
         var _loc3_:* = null as ContactIterator;
         if(ContactIterator.zpp_pool == null)
         {
            ZPP_ContactList.§internal§ = true;
            _loc3_ = new ContactIterator();
            ZPP_ContactList.§internal§ = false;
            _loc2_ = _loc3_;
         }
         else
         {
            _loc3_ = ContactIterator.zpp_pool;
            ContactIterator.zpp_pool = _loc3_.zpp_next;
            _loc2_ = _loc3_;
         }
         _loc2_.zpp_i = 0;
         _loc2_.zpp_inner = param1;
         _loc2_.zpp_critical = false;
         return _loc2_;
      }
      
      public function next() : Contact
      {
         zpp_critical = false;
         var _temp_2:* = zpp_inner;
         var _loc1_:int;
         zpp_i = int((_loc1_ = zpp_i) + 1);
         return _temp_2.at(_loc1_);
      }
      
      public function hasNext() : Boolean
      {
         var _loc3_:* = null as ZPP_Contact;
         var _loc4_:* = null as ZPP_Contact;
         zpp_inner.zpp_inner.valmod();
         var _loc2_:ContactList = zpp_inner;
         _loc2_.zpp_inner.valmod();
         if(_loc2_.zpp_inner.zip_length)
         {
            _loc2_.zpp_inner.zip_length = false;
            _loc2_.zpp_inner.user_length = 0;
            _loc3_ = _loc2_.zpp_inner.inner.next;
            while(_loc3_ != null)
            {
               _loc4_ = _loc3_;
               if(_loc4_.active && _loc4_.arbiter.active)
               {
                  ++_loc2_.zpp_inner.user_length;
               }
               _loc3_ = _loc3_.next;
            }
         }
         var _loc1_:int = _loc2_.zpp_inner.user_length;
         zpp_critical = true;
         if(zpp_i < _loc1_)
         {
            return true;
         }
         zpp_next = ContactIterator.zpp_pool;
         ContactIterator.zpp_pool = this;
         zpp_inner = null;
         return false;
      }
   }
}

