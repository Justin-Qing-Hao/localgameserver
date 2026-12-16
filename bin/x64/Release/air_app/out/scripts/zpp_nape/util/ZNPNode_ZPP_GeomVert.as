package zpp_nape.util
{
   import zpp_nape.geom.ZPP_GeomVert;
   
   public class ZNPNode_ZPP_GeomVert
   {
      
      public static var zpp_pool:ZNPNode_ZPP_GeomVert = null;
      
      public var next:ZNPNode_ZPP_GeomVert = null;
      
      public var elt:ZPP_GeomVert = null;
      
      public function ZNPNode_ZPP_GeomVert()
      {
      }
   }
}

