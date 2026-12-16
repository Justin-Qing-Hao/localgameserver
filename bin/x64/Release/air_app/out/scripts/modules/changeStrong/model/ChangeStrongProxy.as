package modules.changeStrong.model
{
   import models.proxys.RequestProxy;
   
   public class ChangeStrongProxy extends RequestProxy
   {
      
      public static const NAME:String = "ChangeStrongProxy";
      
      public function ChangeStrongProxy(param1:String = null, param2:Object = null)
      {
         super("ChangeStrongProxy",param2);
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

