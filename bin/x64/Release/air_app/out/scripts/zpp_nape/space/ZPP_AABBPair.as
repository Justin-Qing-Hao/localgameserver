package zpp_nape.space
{
   import zpp_nape.dynamics.ZPP_Arbiter;
   
   public class ZPP_AABBPair
   {
      
      public static var zpp_pool:ZPP_AABBPair = null;
      
      public var sleeping:Boolean = false;
      
      public var next:ZPP_AABBPair = null;
      
      public var n2:ZPP_AABBNode = null;
      
      public var n1:ZPP_AABBNode = null;
      
      public var id:int = 0;
      
      public var first:Boolean = false;
      
      public var di:int = 0;
      
      public var arb:ZPP_Arbiter = null;
      
      public function ZPP_AABBPair()
      {
      }
   }
}

