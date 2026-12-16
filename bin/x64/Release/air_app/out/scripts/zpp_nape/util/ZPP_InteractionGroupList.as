package zpp_nape.util
{
   import nape.dynamics.InteractionGroupList;
   
   public class ZPP_InteractionGroupList
   {
      
      public static var §internal§:Boolean = false;
      
      public var zip_length:Boolean = false;
      
      public var user_length:int = 0;
      
      public var subber:Function = null;
      
      public var reverse_flag:Boolean = false;
      
      public var push_ite:ZNPNode_ZPP_InteractionGroup = null;
      
      public var post_adder:Function = null;
      
      public var outer:InteractionGroupList = null;
      
      public var inner:ZNPList_ZPP_InteractionGroup = null;
      
      public var immutable:Boolean = false;
      
      public var dontremove:Boolean = false;
      
      public var at_ite:ZNPNode_ZPP_InteractionGroup = null;
      
      public var at_index:int = 0;
      
      public var adder:Function = null;
      
      public var _validate:Function = null;
      
      public var _modifiable:Function = null;
      
      public var _invalidated:Boolean = false;
      
      public var _invalidate:Function = null;
      
      public function ZPP_InteractionGroupList()
      {
         inner = new ZNPList_ZPP_InteractionGroup();
         _invalidated = true;
      }
      
      public static function get(param1:ZNPList_ZPP_InteractionGroup, param2:Boolean = false) : InteractionGroupList
      {
         var _loc3_:InteractionGroupList = new InteractionGroupList();
         _loc3_.zpp_inner.inner = param1;
         if(param2)
         {
            _loc3_.zpp_inner.immutable = true;
         }
         _loc3_.zpp_inner.zip_length = true;
         return _loc3_;
      }
      
      public function valmod() : void
      {
         validate();
         if(inner.modified)
         {
            if(inner.pushmod)
            {
               push_ite = null;
            }
            at_ite = null;
            inner.modified = false;
            inner.pushmod = false;
            zip_length = true;
         }
      }
      
      public function validate() : void
      {
         if(_invalidated)
         {
            _invalidated = false;
            if(_validate != null)
            {
               _validate();
            }
         }
      }
      
      public function modify_test() : void
      {
      }
      
      public function modified() : void
      {
         zip_length = true;
         at_ite = null;
         push_ite = null;
      }
      
      public function invalidate() : void
      {
         _invalidated = true;
         if(_invalidate != null)
         {
            _invalidate(this);
         }
      }
   }
}

