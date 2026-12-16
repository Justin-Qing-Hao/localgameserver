package com.wdcgame.engine.model.proxy
{
   import com.wdcgame.engine.model.NpcConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   
   public class NpcProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "NpcProxy";
      
      public function NpcProxy(param1:Object = null, param2:String = "json")
      {
         super("NpcProxy",param1,param2);
      }
      
      public static function getConfigById(param1:int) : NpcConfigVO
      {
         var _loc4_:NpcProxy = ApplicationFacade.getInstance().retrieveProxy("NpcProxy") as NpcProxy;
         if(!_loc4_)
         {
            return null;
         }
         var _loc2_:Object = _loc4_.getData()[param1];
         if(!_loc2_)
         {
            return null;
         }
         var _loc3_:NpcConfigVO = new NpcConfigVO();
         _loc3_.buildFromObject(_loc2_);
         if(!_loc3_.name)
         {
            throw new Error();
         }
         if(!_loc3_.resourceId)
         {
            throw new Error();
         }
         return _loc3_;
      }
   }
}

