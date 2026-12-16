package zpp_nape.util
{
   import zpp_nape.phys.ZPP_Interactor;
   
   public class ZNPNode_ZPP_Interactor
   {
      
      public static var zpp_pool:ZNPNode_ZPP_Interactor = null;
      
      public var next:ZNPNode_ZPP_Interactor = null;
      
      public var elt:ZPP_Interactor = null;
      
      public function ZNPNode_ZPP_Interactor()
      {
      }
   }
}

