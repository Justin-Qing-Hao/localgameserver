package nape.geom
{
   import nape.shape.Shape;
   import zpp_nape.geom.ZPP_ConvexRayResult;
   
   public final class RayResult
   {
      
      public var zpp_inner:ZPP_ConvexRayResult = null;
      
      public function RayResult()
      {
      }
      
      public function toString() : String
      {
         return "{ shape: " + Std.string(zpp_inner.shape) + " distance: " + zpp_inner.toiDistance + " ?inner: " + Std.string(zpp_inner.inner) + " }";
      }
      
      public function get shape() : Shape
      {
         return zpp_inner.shape;
      }
      
      public function get normal() : Vec2
      {
         return zpp_inner.normal;
      }
      
      public function get inner() : Boolean
      {
         return zpp_inner.inner;
      }
      
      public function get distance() : Number
      {
         return zpp_inner.toiDistance;
      }
      
      public function dispose() : void
      {
         zpp_inner.free();
      }
   }
}

