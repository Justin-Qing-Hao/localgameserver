package zpp_nape.geom
{
   import nape.geom.GeomPoly;
   
   public class ZPP_GeomPoly
   {
      
      public var vertices:ZPP_GeomVert = null;
      
      public var outer:GeomPoly = null;
      
      public function ZPP_GeomPoly(param1:GeomPoly)
      {
         outer = param1;
      }
   }
}

