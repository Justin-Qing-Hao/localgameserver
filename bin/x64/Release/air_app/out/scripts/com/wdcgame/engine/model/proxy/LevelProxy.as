package com.wdcgame.engine.model.proxy
{
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   
   public class LevelProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "LevelProxy";
      
      public function LevelProxy(param1:* = null, param2:String = "json")
      {
         super("LevelProxy",param1,param2);
      }
      
      public static function getConfigById(param1:int) : LevelConfigVO
      {
         var _loc2_:LevelConfigVO = null;
         var _loc3_:LevelProxy = ApplicationFacade.getInstance().retrieveProxy("LevelProxy") as LevelProxy;
         if(_loc3_.getData()[param1])
         {
            _loc2_ = new LevelConfigVO();
            _loc2_.buildFromObject(_loc3_.getData()[param1]);
         }
         return _loc2_;
      }
   }
}

