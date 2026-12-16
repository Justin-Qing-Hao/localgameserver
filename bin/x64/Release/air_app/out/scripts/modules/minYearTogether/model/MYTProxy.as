package modules.minYearTogether.model
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.BuffSceneManager;
   import com.ywxgame.models.manager.EveryDayActivity;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.ShareCountManager;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import models.configs.CommonConfig;
   import models.proxys.RequestProxy;
   import models.vo.module.ActivityVo;
   import models.vo.module.ShopVo;
   import models.vo.module.TaskVo;
   import modules.utils.Unify;
   
   public class MYTProxy extends RequestProxy
   {
      
      public static const NAME:String = "MYTProxy";
      
      public static const MYTFont:String = "MYTFont";
      
      private static var helpVo:ActivityVo;
      
      public function MYTProxy(param1:String = null, param2:Object = null)
      {
         super("MYTProxy",param2);
      }
      
      public static function get help() : ActivityVo
      {
         if(!helpVo)
         {
            helpVo = Unify.vo(CommonConfig.yearMinActivityId,"Activity");
         }
         return helpVo;
      }
      
      public static function get taskDataVo() : TaskDataVo
      {
         var _loc3_:int = 0;
         var _loc4_:TaskDataVo = null;
         TaskManager.getIns().type = 5;
         var _loc2_:Array = TaskManager.getIns().current;
         var _loc1_:TaskVo = Unify.vo(CommonConfig.yearMinTaskId,"TaskType");
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc3_];
            if(_loc4_.id == _loc1_.id)
            {
               return _loc4_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public static function get redPoint1() : Boolean
      {
         return EveryDaySetting.getIns().greetCard2Cnt <= 0;
      }
      
      public static function get redPoint2() : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc1_:Boolean = false;
         var _loc4_:Object = EveryDayActivity.getIns().yearGet;
         if(_loc4_ && _loc4_.day)
         {
            _loc2_ = int(_loc4_.day);
            _loc3_ = Unify.vos("YearMinLandingReward");
            _loc5_ = 1;
            while(_loc5_ <= _loc3_.length)
            {
               _loc1_ = !!_loc4_.free[_loc5_];
               if(_loc2_ >= _loc5_ && !_loc1_)
               {
                  return true;
               }
               _loc5_++;
            }
         }
         return taskDataVo ? taskDataVo.isCanGetReward : false;
      }
      
      public static function get redPoint3() : Boolean
      {
         return ShareCountManager.box3 > 0;
      }
      
      public static function get redPoint4() : Boolean
      {
         var _loc8_:int = 0;
         var _loc11_:ShopVo = null;
         var _loc7_:Array = null;
         var _loc6_:Array = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc10_:int = 0;
         var _loc1_:int = 0;
         var _loc9_:int = 0;
         if(Unify.getServerData("MYTFont").noRed)
         {
            return false;
         }
         var _loc5_:ActivityVo = Unify.vo(MYTProxy.help.childIds[3],"Activity");
         var _loc4_:Array = Unify.vosByArray(_loc5_.childIds,"Shop");
         _loc8_ = 0;
         while(_loc8_ < _loc4_.length)
         {
            _loc11_ = _loc4_[_loc8_];
            _loc7_ = _loc11_.consume_subType.split(",");
            _loc6_ = _loc11_.consume_count.split(",");
            _loc2_ = int(_loc7_.length);
            _loc3_ = 0;
            _loc10_ = 0;
            while(_loc10_ < _loc2_)
            {
               _loc1_ = int(_loc7_[_loc10_]);
               _loc9_ = BagModelManager.getIns().getUseItemNumById(_loc1_);
               if(_loc9_ > 0)
               {
                  _loc3_++;
               }
               _loc10_++;
            }
            if(_loc3_ == _loc2_)
            {
               return true;
            }
            _loc8_++;
         }
         return false;
      }
      
      public function getCardReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getGreetCard2Buff",getCardRewardBack,param1);
      }
      
      private function getCardRewardBack(param1:Object) : void
      {
         updateSaveData(param1);
         BuffSceneManager.getIns().initData(param1.buffs);
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("UPDATE_ITEM");
         this.alert(0,"领取成功");
      }
   }
}

