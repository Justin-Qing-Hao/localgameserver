package com.wdcgame.engine.model.proxy
{
   import com.wdcgame.engine.model.buff.BuffConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   
   public class BuffProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "BuffProxy";
      
      public function BuffProxy(param1:*, param2:String = "json")
      {
         super("BuffProxy",param1,param2);
      }
      
      public static function getConfigById(param1:int, param2:Object = null) : BuffConfigVO
      {
         var _loc5_:BuffProxy = ApplicationFacade.getInstance().retrieveProxy("BuffProxy") as BuffProxy;
         var _loc3_:Object = _loc5_.getData()[param1];
         if(param2)
         {
            _loc3_ = param2;
         }
         if(!_loc3_)
         {
            return null;
         }
         var _loc4_:BuffConfigVO = new BuffConfigVO();
         _loc4_.buildFromObject(_loc3_);
         if(isNaN(_loc4_.attributeV1))
         {
            _loc4_.attributeV1 = 0;
         }
         return _loc4_;
      }
   }
}

