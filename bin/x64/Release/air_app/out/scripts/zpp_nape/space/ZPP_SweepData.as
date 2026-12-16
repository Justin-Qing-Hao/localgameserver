package zpp_nape.space
{
   import zpp_nape.geom.ZPP_AABB;
   import zpp_nape.shape.ZPP_Shape;
   
   public class ZPP_SweepData
   {
      
      public static var zpp_pool:ZPP_SweepData = null;
      
      public var shape:ZPP_Shape = null;
      
      public var prev:ZPP_SweepData = null;
      
      public var next:ZPP_SweepData = null;
      
      public var aabb:ZPP_AABB = null;
      
      public function ZPP_SweepData()
      {
      }
   }
}

