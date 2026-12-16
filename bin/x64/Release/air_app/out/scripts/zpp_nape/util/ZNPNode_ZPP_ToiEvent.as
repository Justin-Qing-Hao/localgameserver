package zpp_nape.util
{
   import zpp_nape.geom.ZPP_ToiEvent;
   
   public class ZNPNode_ZPP_ToiEvent
   {
      
      public static var zpp_pool:ZNPNode_ZPP_ToiEvent = null;
      
      public var next:ZNPNode_ZPP_ToiEvent = null;
      
      public var elt:ZPP_ToiEvent = null;
      
      public function ZNPNode_ZPP_ToiEvent()
      {
      }
   }
}

