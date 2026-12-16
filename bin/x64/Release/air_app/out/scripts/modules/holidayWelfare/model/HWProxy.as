package modules.holidayWelfare.model
{
   import com.ywxgame.models.manager.HWManager;
   import com.ywxgame.models.manager.TaskManager;
   import models.vo.module.HolidayWelfareTaskVo;
   import modules.task.model.TaskProxy;
   import modules.utils.Unify;
   
   public class HWProxy extends TaskProxy
   {
      
      public static const NAME:String = "HWProxy";
      
      public function HWProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public function buyMoney(param1:Object) : void
      {
         sendMessage("scene.activityHandler.buyHolidayMoney",buyMoneyBack,param1);
      }
      
      private function buyMoneyBack(param1:Object) : void
      {
         HWManager.getIns().initData(param1);
         updateSaveData(param1);
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("UPDATE_MAIN");
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getHolidayWelfare",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         HWManager.getIns().initData(param1);
         updateSaveData(param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      override protected function commitBack(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc2_:Object = null;
         var _loc5_:HolidayWelfareTaskVo = null;
         super.commitBack(param1);
         var _loc3_:Array = TaskManager.getIns().holidayDatas;
         var _loc4_:Object = param1.newQuest ? param1.newQuest[0] : null;
         var _loc7_:Object = param1.quest;
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc6_];
            if(_loc2_.id == _loc7_.id)
            {
               _loc2_.status = 3;
               _loc5_ = Unify.vo(_loc2_.id,"HolidayWelfareTask") as HolidayWelfareTaskVo;
               break;
            }
            _loc6_++;
         }
         facade.sendNotification("UPDATE_TASK");
         facade.sendNotification("UPDATE_MAIN");
      }
      
      public function buyWelfare() : void
      {
         sendMessage("scene.activityHandler.buyHolidayWelfare",backFun,{});
      }
      
      protected function backFun(param1:Object) : void
      {
         HWManager.getIns().initData(param1);
         updateSaveData(param1);
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("UPDATE_MAIN");
      }
   }
}

