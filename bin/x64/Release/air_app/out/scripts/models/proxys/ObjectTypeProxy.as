package models.proxys
{
   import com.wdcgame.engine.model.proxy.BaseConfigProxy;
   import com.wdcgame.frame.ApplicationFacade;
   import models.configs.ObjectTypeConfigVO;
   
   public class ObjectTypeProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "ObjectTypeProxy";
      
      public function ObjectTypeProxy(param1:Object = null, param2:String = "json")
      {
         super("ObjectTypeProxy",param1,param2);
      }
      
      public static function getConfigById(param1:int) : ObjectTypeConfigVO
      {
         var _loc2_:ObjectTypeConfigVO = null;
         var _loc3_:ObjectTypeProxy = ApplicationFacade.getInstance().retrieveProxy("ObjectTypeProxy") as ObjectTypeProxy;
         if(_loc3_.getData()[param1])
         {
            _loc2_ = new ObjectTypeConfigVO();
            _loc2_.buildFromObject(_loc3_.getData()[param1]);
         }
         return _loc2_;
      }
   }
}

