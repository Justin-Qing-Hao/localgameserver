package models.proxys
{
   import com.wdcgame.engine.model.proxy.BaseConfigProxy;
   import com.wdcgame.frame.ApplicationFacade;
   
   public class DungeonActivityProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "DungeonActivityProxy";
      
      private static var _configs:Object = {};
      
      public function DungeonActivityProxy(param1:Object = null, param2:String = "json")
      {
         super("DungeonActivityProxy",param1,param2);
      }
      
      public static function getConfigById(param1:int, param2:Boolean = false) : Object
      {
         var _loc3_:DungeonActivityProxy = ApplicationFacade.getInstance().retrieveProxy("DungeonActivityProxy") as DungeonActivityProxy;
         return _loc3_.getData()[param1];
      }
   }
}

