package zpp_nape.space
{
   import zpp_nape.constraint.ZPP_Constraint;
   import zpp_nape.phys.ZPP_Body;
   
   public class ZPP_Component
   {
      
      public static var zpp_pool:ZPP_Component = null;
      
      public var woken:Boolean = false;
      
      public var waket:int = 0;
      
      public var sleeping:Boolean = false;
      
      public var rank:int = 0;
      
      public var parent:ZPP_Component = null;
      
      public var next:ZPP_Component = null;
      
      public var island:ZPP_Island = null;
      
      public var isBody:Boolean = false;
      
      public var constraint:ZPP_Constraint = null;
      
      public var body:ZPP_Body = null;
      
      public function ZPP_Component()
      {
         sleeping = false;
         island = null;
         parent = this;
         rank = 0;
         woken = false;
      }
   }
}

