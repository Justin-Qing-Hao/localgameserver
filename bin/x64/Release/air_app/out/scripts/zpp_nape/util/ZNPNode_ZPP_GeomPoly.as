package zpp_nape.util
{
   import zpp_nape.geom.ZPP_GeomPoly;
   
   public class ZNPNode_ZPP_GeomPoly
   {
      
      public static var zpp_pool:ZNPNode_ZPP_GeomPoly = null;
      
      public var next:ZNPNode_ZPP_GeomPoly = null;
      
      public var elt:ZPP_GeomPoly = null;
      
      public function ZNPNode_ZPP_GeomPoly()
      {
      }
   }
}

