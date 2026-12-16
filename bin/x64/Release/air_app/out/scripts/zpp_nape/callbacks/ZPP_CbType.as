package zpp_nape.callbacks
{
   import nape.callbacks.CbType;
   import nape.constraint.ConstraintList;
   import nape.phys.InteractorList;
   import zpp_nape.ZPP_ID;
   import zpp_nape.util.ZNPList_ZPP_BodyListener;
   import zpp_nape.util.ZNPList_ZPP_CbSet;
   import zpp_nape.util.ZNPList_ZPP_Constraint;
   import zpp_nape.util.ZNPList_ZPP_ConstraintListener;
   import zpp_nape.util.ZNPList_ZPP_InteractionListener;
   import zpp_nape.util.ZNPList_ZPP_Interactor;
   
   public class ZPP_CbType
   {
      
      public static var ANY_SHAPE:nape.callbacks.CbType = new nape.callbacks.CbType();
      
      public static var ANY_BODY:nape.callbacks.CbType = new nape.callbacks.CbType();
      
      public static var ANY_COMPOUND:nape.callbacks.CbType = new nape.callbacks.CbType();
      
      public static var ANY_CONSTRAINT:nape.callbacks.CbType = new nape.callbacks.CbType();
      
      public var wrap_interactors:InteractorList;
      
      public var wrap_constraints:ConstraintList;
      
      public var userData:* = null;
      
      public var outer:nape.callbacks.CbType = null;
      
      public var listeners:ZNPList_ZPP_InteractionListener = null;
      
      public var interactors:ZNPList_ZPP_Interactor = new ZNPList_ZPP_Interactor();
      
      public var id:int = 0;
      
      public var constraints:ZNPList_ZPP_Constraint = new ZNPList_ZPP_Constraint();
      
      public var conlisteners:ZNPList_ZPP_ConstraintListener = null;
      
      public var cbsets:ZNPList_ZPP_CbSet = null;
      
      public var bodylisteners:ZNPList_ZPP_BodyListener = null;
      
      public function ZPP_CbType()
      {
         id = ZPP_ID.CbType();
         listeners = new ZNPList_ZPP_InteractionListener();
         bodylisteners = new ZNPList_ZPP_BodyListener();
         conlisteners = new ZNPList_ZPP_ConstraintListener();
         cbsets = new ZNPList_ZPP_CbSet();
      }
      
      public static function setlt(param1:ZPP_CbType, param2:ZPP_CbType) : Boolean
      {
         return param1.id < param2.id;
      }
   }
}

