package com.wdcgame.engine.model.proxy
{
   import com.wdcgame.engine.model.buff.BuffBuyConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   import flash.utils.Dictionary;
   
   public class BuffBuyProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "BuffBuyProxy";
      
      public static var buffConfigs:Dictionary = new Dictionary();
      
      public function BuffBuyProxy(param1:*, param2:String = "json")
      {
         super("BuffBuyProxy",param1,param2);
      }
      
      public static function getConfigById(param1:int) : BuffBuyConfigVO
      {
         var _loc4_:BuffBuyProxy = ApplicationFacade.getInstance().retrieveProxy("BuffBuyProxy") as BuffBuyProxy;
         var _loc2_:Object = _loc4_.getData()[param1];
         if(!_loc2_)
         {
            return null;
         }
         if(buffConfigs[param1])
         {
            return buffConfigs[param1];
         }
         var _loc3_:BuffBuyConfigVO = new BuffBuyConfigVO();
         _loc3_.buildFromObject(_loc2_);
         buffConfigs[_loc3_.id] = _loc3_;
         return _loc3_;
      }
      
      public static function getAll() : Dictionary
      {
         var _loc2_:Object = ApplicationFacade.getInstance().retrieveProxy("BuffBuyProxy").getData();
         for each(var _loc1_:Object in _loc2_)
         {
            BuffBuyProxy.getConfigById(_loc1_.id);
         }
         return buffConfigs;
      }
   }
}

