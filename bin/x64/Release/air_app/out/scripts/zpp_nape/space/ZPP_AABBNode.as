package zpp_nape.space
{
   import zpp_nape.geom.ZPP_AABB;
   import zpp_nape.shape.ZPP_Shape;
   
   public class ZPP_AABBNode
   {
      
      public static var zpp_pool:ZPP_AABBNode = null;
      
      public var synced:Boolean = false;
      
      public var snext:ZPP_AABBNode = null;
      
      public var shape:ZPP_Shape = null;
      
      public var rayt:Number = 0;
      
      public var parent:ZPP_AABBNode = null;
      
      public var next:ZPP_AABBNode = null;
      
      public var moved:Boolean = false;
      
      public var mnext:ZPP_AABBNode = null;
      
      public var height:int = 0;
      
      public var first_sync:Boolean = false;
      
      public var dyn:Boolean = false;
      
      public var child2:ZPP_AABBNode = null;
      
      public var child1:ZPP_AABBNode = null;
      
      public var aabb:ZPP_AABB = null;
      
      public function ZPP_AABBNode()
      {
         height = -1;
      }
   }
}

