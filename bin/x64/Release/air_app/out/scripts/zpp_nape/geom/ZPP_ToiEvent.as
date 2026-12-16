package zpp_nape.geom
{
   import zpp_nape.dynamics.ZPP_ColArbiter;
   import zpp_nape.shape.ZPP_Shape;
   
   public class ZPP_ToiEvent
   {
      
      public static var zpp_pool:ZPP_ToiEvent = null;
      
      public var toi:Number = 0;
      
      public var slipped:Boolean = false;
      
      public var s2:ZPP_Shape = null;
      
      public var s1:ZPP_Shape = null;
      
      public var next:ZPP_ToiEvent = null;
      
      public var kinematic:Boolean = false;
      
      public var frozen2:Boolean = false;
      
      public var frozen1:Boolean = false;
      
      public var failed:Boolean = false;
      
      public var c2:ZPP_Vec2 = null;
      
      public var c1:ZPP_Vec2 = null;
      
      public var axis:ZPP_Vec2 = null;
      
      public var arbiter:ZPP_ColArbiter = null;
      
      public function ZPP_ToiEvent()
      {
         c1 = new ZPP_Vec2();
         c2 = new ZPP_Vec2();
         axis = new ZPP_Vec2();
      }
   }
}

