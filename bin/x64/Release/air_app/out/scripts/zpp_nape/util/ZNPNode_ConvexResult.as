package zpp_nape.util
{
   import nape.geom.ConvexResult;
   
   public class ZNPNode_ConvexResult
   {
      
      public static var zpp_pool:ZNPNode_ConvexResult = null;
      
      public var next:ZNPNode_ConvexResult = null;
      
      public var elt:ConvexResult = null;
      
      public function ZNPNode_ConvexResult()
      {
      }
   }
}

