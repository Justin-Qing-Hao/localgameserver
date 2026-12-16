package zpp_nape.util
{
   import zpp_nape.space.ZPP_CallbackSet;
   
   public class ZNPNode_ZPP_CallbackSet
   {
      
      public static var zpp_pool:ZNPNode_ZPP_CallbackSet = null;
      
      public var next:ZNPNode_ZPP_CallbackSet = null;
      
      public var elt:ZPP_CallbackSet = null;
      
      public function ZNPNode_ZPP_CallbackSet()
      {
      }
   }
}

