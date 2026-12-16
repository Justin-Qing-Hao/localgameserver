package zpp_nape.constraint
{
   import nape.phys.Body;
   
   public class ZPP_CopyHelper
   {
      
      public var id:int = 0;
      
      public var cb:Function = null;
      
      public var bc:Body = null;
      
      public function ZPP_CopyHelper()
      {
      }
      
      public static function dict(param1:int, param2:Body) : ZPP_CopyHelper
      {
         var _loc3_:ZPP_CopyHelper = new ZPP_CopyHelper();
         _loc3_.id = param1;
         _loc3_.bc = param2;
         return _loc3_;
      }
      
      public static function todo(param1:int, param2:Function) : ZPP_CopyHelper
      {
         var _loc3_:ZPP_CopyHelper = new ZPP_CopyHelper();
         _loc3_.id = param1;
         _loc3_.cb = param2;
         return _loc3_;
      }
   }
}

