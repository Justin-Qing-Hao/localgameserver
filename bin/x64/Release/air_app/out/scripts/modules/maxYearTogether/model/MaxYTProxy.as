package modules.maxYearTogether.model
{
   import models.proxys.RequestProxy;
   
   public class MaxYTProxy extends RequestProxy
   {
      
      public static const NAME:String = "MaxYTProxy";
      
      public function MaxYTProxy(param1:String = null, param2:Object = null)
      {
         super("MaxYTProxy",param2);
      }
      
      public function compound(param1:Object) : void
      {
         sendMessage("scene.fashionHandler.advance",compoundBack,param1);
      }
      
      private function compoundBack(param1:Object) : void
      {
      }
   }
}

