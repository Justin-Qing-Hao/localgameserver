package models.proxys
{
   public class ModuleInitDataProxy extends RequestProxy
   {
      
      public static const NAME:String = "ModuleInitDataProxy";
      
      public var backFun:Function;
      
      public function ModuleInitDataProxy()
      {
         super("ModuleInitDataProxy",null);
      }
      
      public function execute(param1:String) : void
      {
         var _loc2_:String = param1;
         if("double11Dog" !== _loc2_)
         {
            backFunction(null);
            return;
         }
         sendMessage("scene.activityHandler.getDouble11Data",backFunction);
      }
      
      private function backFunction(param1:Object) : void
      {
         this.backFun(param1);
      }
   }
}

