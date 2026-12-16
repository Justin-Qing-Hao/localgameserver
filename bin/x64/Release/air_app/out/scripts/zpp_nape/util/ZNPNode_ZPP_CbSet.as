package zpp_nape.util
{
   import zpp_nape.callbacks.ZPP_CbSet;
   
   public class ZNPNode_ZPP_CbSet
   {
      
      public static var zpp_pool:ZNPNode_ZPP_CbSet = null;
      
      public var next:ZNPNode_ZPP_CbSet = null;
      
      public var elt:ZPP_CbSet = null;
      
      public function ZNPNode_ZPP_CbSet()
      {
      }
   }
}

