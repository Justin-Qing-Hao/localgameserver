package modules.footBall.model
{
   import models.proxys.RequestProxy;
   
   public class FootBallProxy extends RequestProxy
   {
      
      public static const NAME:String = "PetElfProxy";
      
      public function FootBallProxy(param1:String = null, param2:Object = null)
      {
         super("PetElfProxy",param2);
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

