package modules.pvpPlayer.model
{
   import models.proxys.RequestProxy;
   
   public class PvpPlayerProxy extends RequestProxy
   {
      
      public static const NAME:String = "PvpPlayerProxy";
      
      public function PvpPlayerProxy(param1:String = null, param2:Object = null)
      {
         super("PvpPlayerProxy",param2);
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

