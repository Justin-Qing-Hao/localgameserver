package zpp_nape.util
{
   import zpp_nape.space.ZPP_AABBNode;
   
   public class ZNPNode_ZPP_AABBNode
   {
      
      public static var zpp_pool:ZNPNode_ZPP_AABBNode = null;
      
      public var next:ZNPNode_ZPP_AABBNode = null;
      
      public var elt:ZPP_AABBNode = null;
      
      public function ZNPNode_ZPP_AABBNode()
      {
      }
   }
}

