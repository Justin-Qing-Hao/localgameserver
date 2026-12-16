package zpp_nape.util
{
   import zpp_nape.constraint.ZPP_Constraint;
   
   public class ZNPNode_ZPP_Constraint
   {
      
      public static var zpp_pool:ZNPNode_ZPP_Constraint = null;
      
      public var next:ZNPNode_ZPP_Constraint = null;
      
      public var elt:ZPP_Constraint = null;
      
      public function ZNPNode_ZPP_Constraint()
      {
      }
   }
}

