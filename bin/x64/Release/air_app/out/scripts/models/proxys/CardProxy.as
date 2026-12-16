package models.proxys
{
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.proxy.BaseConfigProxy;
   import com.wdcgame.frame.ApplicationFacade;
   import models.configs.CardConfigVO;
   
   public class CardProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "CardProxy";
      
      private static var _configs:Object = {};
      
      public function CardProxy(param1:Object = null, param2:String = "json")
      {
         super("CardProxy",param1,param2);
      }
      
      public static function getConfigById(param1:int, param2:Boolean = false) : CardConfigVO
      {
         var _loc3_:CardConfigVO = null;
         if(_configs[param1] && param2 == false)
         {
            return _configs[param1];
         }
         var _loc4_:CardProxy = ApplicationFacade.getInstance().retrieveProxy("CardProxy") as CardProxy;
         var _loc5_:Object = _loc4_.getData()[param1];
         if(!_loc5_)
         {
            throw new NullError("Card表中找不到=" + param1);
         }
         _loc3_ = new CardConfigVO();
         _loc3_.buildFromObject(_loc5_);
         if(param2 == false)
         {
            _configs[param1] = _loc3_;
         }
         return _loc3_;
      }
   }
}

