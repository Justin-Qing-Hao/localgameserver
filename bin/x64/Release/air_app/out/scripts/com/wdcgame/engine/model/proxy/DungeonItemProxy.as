package com.wdcgame.engine.model.proxy
{
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.DungeonItemVO;
   import com.wdcgame.frame.ApplicationFacade;
   
   public class DungeonItemProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "DungeonItemProxy";
      
      public function DungeonItemProxy(param1:* = null, param2:String = "json")
      {
         super("DungeonItemProxy",param1);
      }
      
      public static function getConfigById(param1:int) : DungeonItemVO
      {
         var _loc3_:DungeonItemProxy = ApplicationFacade.getInstance().retrieveProxy("DungeonItemProxy") as DungeonItemProxy;
         var _loc2_:DungeonItemVO = new DungeonItemVO();
         if(!_loc3_.getData()[param1])
         {
            return null;
         }
         _loc2_.buildFromObject(_loc3_.getData()[param1]);
         return _loc2_;
      }
   }
}

