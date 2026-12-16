package zpp_nape.util
{
   import nape.geom.RayResult;
   
   public class ZNPNode_RayResult
   {
      
      public static var zpp_pool:ZNPNode_RayResult = null;
      
      public var next:ZNPNode_RayResult = null;
      
      public var elt:RayResult = null;
      
      public function ZNPNode_RayResult()
      {
      }
   }
}

