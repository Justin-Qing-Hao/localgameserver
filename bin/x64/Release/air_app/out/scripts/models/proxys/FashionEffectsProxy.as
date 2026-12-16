package models.proxys
{
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.proxy.BaseConfigProxy;
   import com.wdcgame.frame.ApplicationFacade;
   
   public class FashionEffectsProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "FashionEffectsProxy";
      
      private static var _configs:Array = [];
      
      public function FashionEffectsProxy(param1:Object = null, param2:String = "json")
      {
         super("FashionEffectsProxy",param1,param2);
      }
      
      public static function getConfigById(param1:int, param2:Boolean = false) : Object
      {
         if(_configs[param1] && param2 == false)
         {
            return _configs[param1];
         }
         var _loc3_:FashionEffectsProxy = ApplicationFacade.getInstance().retrieveProxy("FashionEffectsProxy") as FashionEffectsProxy;
         if(!_loc3_.getData())
         {
            return null;
         }
         var _loc4_:Object = _loc3_.getData()[param1];
         if(!_loc4_)
         {
            throw new NullError("FashionEffects表中找不到=" + param1);
         }
         if(param2 == false)
         {
            _configs[param1] = _loc4_;
         }
         return _loc4_;
      }
      
      public static function getConfigBy_originalFashionId(param1:String, param2:Boolean = false) : Object
      {
         var _loc3_:FashionEffectsProxy = ApplicationFacade.getInstance().retrieveProxy("FashionEffectsProxy") as FashionEffectsProxy;
         if(!_loc3_.getData())
         {
            return null;
         }
         var _loc5_:Object = _loc3_.getData();
         for each(var _loc4_:Object in _loc5_)
         {
            if(_loc4_.originalFashionId == param1)
            {
               return _loc4_;
            }
         }
         return null;
      }
   }
}

