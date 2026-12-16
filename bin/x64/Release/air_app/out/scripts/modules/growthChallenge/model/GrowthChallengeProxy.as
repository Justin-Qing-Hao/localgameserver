package modules.growthChallenge.model
{
   import com.ywxgame.models.manager.BuffSceneManager;
   import com.ywxgame.models.manager.GrowthManager;
   import models.vo.module.GrowthHelperVo;
   import modules.task.model.TaskProxy;
   
   public class GrowthChallengeProxy extends TaskProxy
   {
      
      public static const NAME:String = "GrowthChallengeProxy";
      
      public function GrowthChallengeProxy(param1:String = null, param2:Object = null)
      {
         super("GrowthChallengeProxy",param2);
      }
      
      public static function get helpVo() : GrowthHelperVo
      {
         return GrowthManager.getIns().helpVo;
      }
      
      override protected function commitBack(param1:Object) : void
      {
         var _loc2_:int = param1.give.length - 1;
         if(param1.give[_loc2_].type == "buff")
         {
            BuffSceneManager.getIns().initData(param1.give[_loc2_].data);
         }
         super.commitBack(param1);
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getGrowthChallenge",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         GrowthManager.getIns().initData(param1);
         updateSaveData(param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function buyWelfare() : void
      {
         sendMessage("scene.activityHandler.buyGrowthChallenge",buyWelfareBack,data);
      }
      
      private function buyWelfareBack(param1:Object) : void
      {
         GrowthManager.getIns().initData(param1);
         updateSaveData(param1);
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("UPDATE_MAIN");
      }
   }
}

