package nape.callbacks
{
   import nape.constraint.ConstraintList;
   import nape.phys.InteractorList;
   import zpp_nape.callbacks.ZPP_CbType;
   import zpp_nape.util.ZPP_ConstraintList;
   import zpp_nape.util.ZPP_InteractorList;
   
   public final class CbType
   {
      
      public var zpp_inner:ZPP_CbType = null;
      
      public function CbType()
      {
         zpp_inner = new ZPP_CbType();
         zpp_inner.outer = this;
      }
      
      public static function get ANY_BODY() : CbType
      {
         return ZPP_CbType.ANY_BODY;
      }
      
      public static function get ANY_CONSTRAINT() : CbType
      {
         return ZPP_CbType.ANY_CONSTRAINT;
      }
      
      public static function get ANY_SHAPE() : CbType
      {
         return ZPP_CbType.ANY_SHAPE;
      }
      
      public static function get ANY_COMPOUND() : CbType
      {
         return ZPP_CbType.ANY_COMPOUND;
      }
      
      public function toString() : String
      {
         if(this == ZPP_CbType.ANY_BODY)
         {
            return "ANY_BODY";
         }
         if(this == ZPP_CbType.ANY_SHAPE)
         {
            return "ANY_SHAPE";
         }
         if(this == ZPP_CbType.ANY_COMPOUND)
         {
            return "ANY_COMPOUND";
         }
         if(this == ZPP_CbType.ANY_CONSTRAINT)
         {
            return "ANY_CONSTRAINT";
         }
         return "CbType#" + zpp_inner.id;
      }
      
      public function including(param1:*) : OptionType
      {
         return new OptionType(this).including(param1);
      }
      
      public function get userData() : *
      {
         if(zpp_inner.userData == null)
         {
            zpp_inner.userData = {};
         }
         return zpp_inner.userData;
      }
      
      public function get interactors() : InteractorList
      {
         if(zpp_inner.wrap_interactors == null)
         {
            zpp_inner.wrap_interactors = ZPP_InteractorList.get(zpp_inner.interactors,true);
         }
         return zpp_inner.wrap_interactors;
      }
      
      public function get id() : int
      {
         return zpp_inner.id;
      }
      
      public function get constraints() : ConstraintList
      {
         if(zpp_inner.wrap_constraints == null)
         {
            zpp_inner.wrap_constraints = ZPP_ConstraintList.get(zpp_inner.constraints,true);
         }
         return zpp_inner.wrap_constraints;
      }
      
      public function excluding(param1:*) : OptionType
      {
         return new OptionType(this).excluding(param1);
      }
   }
}

