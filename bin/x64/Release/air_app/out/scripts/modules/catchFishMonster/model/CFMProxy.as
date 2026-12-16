package modules.catchFishMonster.model
{
   import models.proxys.RequestProxy;
   
   public class CFMProxy extends RequestProxy
   {
      
      public static const NAME:String = "CFMProxy";
      
      public function CFMProxy(param1:String = null, param2:Object = null)
      {
         super("CFMProxy",param2);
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

