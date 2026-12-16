package zpp_nape.geom
{
   import nape.geom.Vec3;
   
   public class ZPP_Vec3
   {
      
      public var z:Number = 0;
      
      public var y:Number = 0;
      
      public var x:Number = 0;
      
      public var outer:Vec3 = null;
      
      public var immutable:Boolean = false;
      
      public var _validate:Object = null;
      
      public function ZPP_Vec3()
      {
         immutable = false;
         _validate = null;
      }
   }
}

