package models.proxys
{
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.proxy.BaseConfigProxy;
   import com.wdcgame.frame.ApplicationFacade;
   import models.vo.DungeonTowerConfigVO;
   
   public class DungeonTowerProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "DungeonTowerProxy";
      
      private static var _configs:Object = {};
      
      public function DungeonTowerProxy(param1:Object = null, param2:String = "json")
      {
         super("DungeonTowerProxy",param1,param2);
      }
      
      public static function getConfigById(param1:int, param2:Boolean = false) : DungeonTowerConfigVO
      {
         var _loc3_:DungeonTowerConfigVO = null;
         if(_configs[param1] && param2 == false)
         {
            return _configs[param1];
         }
         var _loc4_:DungeonTowerProxy = ApplicationFacade.getInstance().retrieveProxy("DungeonTowerProxy") as DungeonTowerProxy;
         if(_loc4_.getData()[param1])
         {
            _loc3_ = new DungeonTowerConfigVO();
            _loc3_.buildFromObject(_loc4_.getData()[param1]);
            if(param2 == false)
            {
               _configs[param1] = _loc3_;
            }
            return _loc3_;
         }
         throw new NullError("找不到" + param1);
      }
      
      public static function getConfigByLevelId(param1:int) : DungeonTowerConfigVO
      {
         var _loc3_:DungeonTowerConfigVO = null;
         var _loc2_:Object = null;
         var _loc4_:DungeonTowerProxy = ApplicationFacade.getInstance().retrieveProxy("DungeonTowerProxy") as DungeonTowerProxy;
         if(_loc4_.getData())
         {
            _loc2_ = _loc4_.getData();
            for each(var _loc5_:Object in _loc2_)
            {
               if(_loc5_.id == param1)
               {
                  _loc3_ = DungeonTowerProxy.getConfigById(_loc5_.id);
                  break;
               }
            }
         }
         return _loc3_;
      }
   }
}

