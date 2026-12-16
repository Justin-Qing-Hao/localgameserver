package models.proxys
{
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.proxy.BaseConfigProxy;
   import com.wdcgame.frame.ApplicationFacade;
   import models.configs.BuffRewardConfigVO;
   
   public class BuffRewardProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "BuffRewardProxy";
      
      private static var _configs:Array = [];
      
      public function BuffRewardProxy(param1:Object = null, param2:String = "json")
      {
         super("BuffRewardProxy",param1,param2);
      }
      
      public static function getConfigById(param1:int, param2:Boolean = false) : BuffRewardConfigVO
      {
         var _loc3_:BuffRewardConfigVO = null;
         if(_configs[param1] && param2 == false)
         {
            return _configs[param1];
         }
         var _loc4_:BuffRewardProxy = ApplicationFacade.getInstance().retrieveProxy("BuffRewardProxy") as BuffRewardProxy;
         var _loc5_:Object = _loc4_.getData()[param1];
         if(!_loc5_)
         {
            throw new NullError("BuffReward表中找不到=" + param1);
         }
         _loc3_ = new BuffRewardConfigVO();
         _loc3_.buildFromObject(_loc5_);
         if(param2 == false)
         {
            _configs[param1] = _loc3_;
         }
         return _loc3_;
      }
   }
}

