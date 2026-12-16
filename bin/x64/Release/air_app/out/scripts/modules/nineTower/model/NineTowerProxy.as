package modules.nineTower.model
{
   import models.proxys.RequestProxy;
   
   public class NineTowerProxy extends RequestProxy
   {
      
      public static const NAME:String = "MidAutumnProxy";
      
      public function NineTowerProxy(param1:String = null, param2:Object = null)
      {
         super("MidAutumnProxy",param2);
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

