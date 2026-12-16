package models.proxys
{
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.proxy.BaseConfigProxy;
   import com.wdcgame.frame.ApplicationFacade;
   import models.configs.DungeonGradeConfigVO;
   
   public class DungeonGradeProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "DungeonGradeProxy";
      
      private static var _configs:Object = {};
      
      public function DungeonGradeProxy(param1:Object = null, param2:String = "json")
      {
         super("DungeonGradeProxy",param1,param2);
      }
      
      public static function getConfigById(param1:int, param2:Boolean = false) : DungeonGradeConfigVO
      {
         var _loc3_:DungeonGradeConfigVO = null;
         if(_configs[param1] && param2 == false)
         {
            return _configs[param1];
         }
         var _loc4_:DungeonGradeProxy = ApplicationFacade.getInstance().retrieveProxy("DungeonGradeProxy") as DungeonGradeProxy;
         var _loc5_:Object = _loc4_.getData()[param1];
         if(!_loc5_)
         {
            throw new NullError("DungeonGrade表中找不到=" + param1);
         }
         _loc3_ = new DungeonGradeConfigVO();
         _loc3_.buildFromObject(_loc5_);
         if(param2 == false)
         {
            _configs[param1] = _loc3_;
         }
         return _loc3_;
      }
   }
}

