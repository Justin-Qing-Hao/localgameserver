package nape.geom
{
   import nape.shape.Shape;
   import zpp_nape.geom.ZPP_ConvexRayResult;
   
   public final class ConvexResult
   {
      
      public var zpp_inner:ZPP_ConvexRayResult = null;
      
      public function ConvexResult()
      {
      }
      
      public function toString() : String
      {
         return "{ shape: " + Std.string(zpp_inner.shape) + " toi: " + zpp_inner.toiDistance + " }";
      }
      
      public function get toi() : Number
      {
         return zpp_inner.toiDistance;
      }
      
      public function get shape() : Shape
      {
         return zpp_inner.shape;
      }
      
      public function get position() : Vec2
      {
         return zpp_inner.position;
      }
      
      public function get normal() : Vec2
      {
         return zpp_inner.normal;
      }
      
      public function dispose() : void
      {
         zpp_inner.free();
      }
   }
}

