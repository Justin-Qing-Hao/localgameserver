package zpp_nape.util
{
   import zpp_nape.geom.ZPP_PartitionVertex;
   
   public class ZNPNode_ZPP_PartitionVertex
   {
      
      public static var zpp_pool:ZNPNode_ZPP_PartitionVertex = null;
      
      public var next:ZNPNode_ZPP_PartitionVertex = null;
      
      public var elt:ZPP_PartitionVertex = null;
      
      public function ZNPNode_ZPP_PartitionVertex()
      {
      }
   }
}

