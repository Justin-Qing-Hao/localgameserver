package zpp_nape.util
{
   import zpp_nape.dynamics.ZPP_Arbiter;
   
   public class ZNPNode_ZPP_Arbiter
   {
      
      public static var zpp_pool:ZNPNode_ZPP_Arbiter = null;
      
      public var next:ZNPNode_ZPP_Arbiter = null;
      
      public var elt:ZPP_Arbiter = null;
      
      public function ZNPNode_ZPP_Arbiter()
      {
      }
   }
}

