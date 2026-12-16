package modules.gemResolve.model
{
   import models.proxys.RequestProxy;
   
   public class GemResolveProxy extends RequestProxy
   {
      
      public static const NAME:String = "MidAutumnProxy";
      
      public function GemResolveProxy(param1:String = null, param2:Object = null)
      {
         super("MidAutumnProxy",param2);
      }
      
      public function resolveGem(param1:Object) : void
      {
         sendMessage("scene.equipHandler.gemResolve",resolveGemBack,param1);
      }
      
      private function resolveGemBack(param1:Object) : void
      {
         updateSaveData(param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function resolveHaloItem(param1:Object) : void
      {
         sendMessage("scene.haloHandler.haloItemResolve",resolveHaloItemBack,param1);
      }
      
      private function resolveHaloItemBack(param1:Object) : void
      {
         updateSaveData(param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function resolveSerectItem(param1:Object) : void
      {
         sendMessage("scene.skillHandler.secretItemResolve",resolveSerectItemBack,param1);
      }
      
      private function resolveSerectItemBack(param1:Object) : void
      {
         updateSaveData(param1);
         facade.sendNotification("UPDATE_ITEM");
      }
   }
}

