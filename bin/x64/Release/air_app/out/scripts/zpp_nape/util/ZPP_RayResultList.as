package zpp_nape.util
{
   import nape.geom.RayResultList;
   
   public class ZPP_RayResultList
   {
      
      public static var §internal§:Boolean = false;
      
      public var zip_length:Boolean = false;
      
      public var user_length:int = 0;
      
      public var subber:Function = null;
      
      public var reverse_flag:Boolean = false;
      
      public var push_ite:ZNPNode_RayResult = null;
      
      public var post_adder:Function = null;
      
      public var outer:RayResultList = null;
      
      public var inner:ZNPList_RayResult = null;
      
      public var immutable:Boolean = false;
      
      public var dontremove:Boolean = false;
      
      public var at_ite:ZNPNode_RayResult = null;
      
      public var at_index:int = 0;
      
      public var adder:Function = null;
      
      public var _validate:Function = null;
      
      public var _modifiable:Function = null;
      
      public var _invalidated:Boolean = false;
      
      public var _invalidate:Function = null;
      
      public function ZPP_RayResultList()
      {
         inner = new ZNPList_RayResult();
         _invalidated = true;
      }
      
      public static function get(param1:ZNPList_RayResult, param2:Boolean = false) : RayResultList
      {
         var _loc3_:RayResultList = new RayResultList();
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

