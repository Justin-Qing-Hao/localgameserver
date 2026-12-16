package com.wdcgame.engine.model.proxy
{
   import com.wdcgame.engine.model.SceneConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   
   public class SceneProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "SceneProxyProxy";
      
      public function SceneProxy(param1:* = null, param2:String = "json")
      {
         super("SceneProxyProxy",param1,param2);
      }
      
      public static function getConfigById(param1:int) : SceneConfigVO
      {
         var _loc2_:SceneConfigVO = null;
         var _loc3_:SceneProxy = ApplicationFacade.getInstance().retrieveProxy("SceneProxyProxy") as SceneProxy;
         if(_loc3_.getData()[param1])
         {
            _loc2_ = new SceneConfigVO();
            _loc2_.buildFromObject(_loc3_.getData()[param1]);
         }
         return _loc2_;
      }
   }
}

