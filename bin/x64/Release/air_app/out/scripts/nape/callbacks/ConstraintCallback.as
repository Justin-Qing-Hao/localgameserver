package nape.callbacks
{
   import nape.constraint.Constraint;
   import zpp_nape.util.ZPP_Flags;
   
   public final class ConstraintCallback extends Callback
   {
      
      public function ConstraintCallback()
      {
         super();
      }
      
      override public function toString() : String
      {
         var _loc1_:String = "Cb:";
         _loc1_ += ["WAKE","SLEEP","BREAK"][zpp_inner.event - ZPP_Flags.id_CbEvent_WAKE];
         _loc1_ += ":" + zpp_inner.constraint.outer.toString();
         return _loc1_ + (" : listener: " + Std.string(zpp_inner.listener.outer));
      }
      
      public function get constraint() : Constraint
      {
         return zpp_inner.constraint.outer;
      }
   }
}

