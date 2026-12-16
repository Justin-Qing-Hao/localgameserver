package zpp_nape.util
{
   import zpp_nape.callbacks.ZPP_InteractionListener;
   
   public class ZNPNode_ZPP_InteractionListener
   {
      
      public static var zpp_pool:ZNPNode_ZPP_InteractionListener = null;
      
      public var next:ZNPNode_ZPP_InteractionListener = null;
      
      public var elt:ZPP_InteractionListener = null;
      
      public function ZNPNode_ZPP_InteractionListener()
      {
      }
   }
}

