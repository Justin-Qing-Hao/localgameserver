package models.proxys
{
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.proxy.BaseConfigProxy;
   import com.wdcgame.frame.ApplicationFacade;
   import models.configs.PetHetiAttributeConfigVO;
   
   public class PetHetiAttributeProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "PetHetiAttributeProxy";
      
      private static var _configs:Object = {};
      
      public function PetHetiAttributeProxy(param1:Object = null, param2:String = "json")
      {
         super("PetHetiAttributeProxy",param1,param2);
      }
      
      public static function getConfigById(param1:int, param2:Boolean = false) : PetHetiAttributeConfigVO
      {
         var _loc3_:PetHetiAttributeConfigVO = null;
         if(_configs[param1] && param2 == false)
         {
            return _configs[param1];
         }
         var _loc4_:PetHetiAttributeProxy = ApplicationFacade.getInstance().retrieveProxy("PetHetiAttributeProxy") as PetHetiAttributeProxy;
         var _loc5_:Object = _loc4_.getData()[param1];
         if(!_loc5_)
         {
            throw new NullError("PetHetiAttribute表中找不到=" + param1);
         }
         _loc3_ = new PetHetiAttributeConfigVO();
         _loc3_.buildFromObject(_loc5_);
         if(param2 == false)
         {
            _configs[param1] = _loc3_;
         }
         return _loc3_;
      }
      
      public static function getObjectById(param1:int, param2:Boolean = false) : Object
      {
         var _loc3_:PetHetiAttributeProxy = ApplicationFacade.getInstance().retrieveProxy("PetHetiAttributeProxy") as PetHetiAttributeProxy;
         var _loc4_:Object = _loc3_.getData()[param1];
         if(!_loc4_)
         {
            throw new NullError("PetHetiAttribute表中找不到=" + param1);
         }
         return _loc4_;
      }
   }
}

