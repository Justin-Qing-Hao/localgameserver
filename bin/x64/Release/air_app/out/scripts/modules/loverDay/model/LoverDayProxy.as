package modules.loverDay.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.LoverDayManager;
   import modules.task.model.TaskProxy;
   
   public class LoverDayProxy extends TaskProxy
   {
      
      public static const NAME:String = "LoverDayProxy";
      
      public function LoverDayProxy(param1:String = null, param2:Object = null)
      {
         super("LoverDayProxy",param2);
      }
      
      public function getLandReward(param1:Function) : void
      {
         var getLandRewardBack:Function = param1;
         var backFunction:* = function(param1:*):void
         {
            LoverDayManager.getIns().initData(param1);
            updateSaveData(param1);
            getLandRewardBack();
         };
         sendMessage("scene.activityHandler.getValentineDayLandingReward",backFunction,{});
      }
      
      public function getDayReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getValentineDayDailyReward",getDayRewardBack,param1);
      }
      
      private function getDayRewardBack(param1:Object) : void
      {
         alert(0,"领取成功");
         this.updateSaveData(param1);
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function getCode(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getValentineDayActiveCode",getCodeBack,param1);
      }
      
      private function getCodeBack(param1:Object) : void
      {
         alert(0,"领取成功");
         LoverDayManager.getIns().codes = LoverDayManager.getIns().codes.concat(param1.cdkeys);
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function activeCode(param1:Object) : void
      {
         sendMessage("scene.activityHandler.useValentineDayCode",activeCodeBack,param1);
      }
      
      private function activeCodeBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         LoverDayManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function buyCode(param1:Object) : void
      {
         sendMessage("scene.activityHandler.buyValentineDayCode",buyCodeBack,param1);
      }
      
      private function buyCodeBack(param1:Object) : void
      {
         alert(0,"购买成功");
         this.updateSaveData(param1);
         LoverDayManager.getIns().codes = LoverDayManager.getIns().codes.concat(param1.cdkeys);
         facade.sendNotification("UPDATE_CODE");
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function refreshCode(param1:Object) : void
      {
         sendMessage("scene.activityHandler.refreshValentineDayCodeStatus",refreshCodeBack,param1);
      }
      
      private function refreshCodeBack(param1:Object) : void
      {
         LoverDayManager.getIns().codes = param1.codes;
         facade.sendNotification("UPDATE_CODE");
      }
   }
}

