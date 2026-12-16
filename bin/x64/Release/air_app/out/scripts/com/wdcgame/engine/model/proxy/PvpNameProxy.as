package com.wdcgame.engine.model.proxy
{
   import com.wdcgame.engine.model.PvpNameConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   
   public class PvpNameProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "PvpNameProxy";
      
      public function PvpNameProxy(param1:Object = null, param2:String = "json")
      {
         super("PvpNameProxy",param1,param2);
      }
      
      public static function getConfigById(param1:int) : PvpNameConfigVO
      {
         var _loc4_:PvpNameProxy = ApplicationFacade.getInstance().retrieveProxy("PvpNameProxy") as PvpNameProxy;
         if(!_loc4_)
         {
            return null;
         }
         var _loc2_:Object = _loc4_.getData()[param1];
         if(!_loc2_)
         {
            return null;
         }
         var _loc3_:PvpNameConfigVO = new PvpNameConfigVO();
         _loc3_.buildFromObject(_loc2_);
         if(!_loc3_.name)
         {
            throw new Error();
         }
         return _loc3_;
      }
   }
}

