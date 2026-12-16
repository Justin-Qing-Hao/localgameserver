package modules.gameEnter.model
{
   import models.proxys.RequestProxy;
   
   public class GEProxy extends RequestProxy
   {
      
      public static const NAME:String = "GEProxy";
      
      public function GEProxy(param1:String = null, param2:Object = null)
      {
         super("GEProxy",param2);
      }
   }
}

