package zpp_nape.util
{
   import zpp_nape.dynamics.ZPP_InteractionGroup;
   
   public class ZNPNode_ZPP_InteractionGroup
   {
      
      public static var zpp_pool:ZNPNode_ZPP_InteractionGroup = null;
      
      public var next:ZNPNode_ZPP_InteractionGroup = null;
      
      public var elt:ZPP_InteractionGroup = null;
      
      public function ZNPNode_ZPP_InteractionGroup()
      {
      }
   }
}

