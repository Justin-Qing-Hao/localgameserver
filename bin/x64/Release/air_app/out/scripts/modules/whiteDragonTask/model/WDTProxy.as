package modules.whiteDragonTask.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.EveryWeekSetting;
   import com.ywxgame.models.manager.TaskManager;
   import models.vo.module.WhiteDragonHelperVo;
   import modules.task.model.TaskProxy;
   import modules.utils.Unify;
   
   public class WDTProxy extends TaskProxy
   {
      
      public static const NAME:String = "WDTProxy";
      
      private static var _help:WhiteDragonHelperVo;
      
      public var commitCallBack:Function;
      
      public function WDTProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public static function removeData() : void
      {
         _help = null;
      }
      
      public static function get help() : WhiteDragonHelperVo
      {
         if(!_help)
         {
            _help = Unify.vo(Unify.getRoleConditions(),"WhiteDragonHelper");
         }
         return _help;
      }
      
      public function getRewardReset(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getResetActivityReward",getRewardResetBack,param1);
      }
      
      private function getRewardResetBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         EveryWeekSetting.getIns().initData(param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function buyWelfare() : void
      {
         sendMessage("scene.activityHandler.openWhiteDragonSuper",backFun,{});
      }
      
      protected function backFun(param1:Object) : void
      {
         if(param1.whiteDragon)
         {
            Unify.player.whiteDragon = param1.whiteDragon;
         }
         updateSaveData(param1);
         TaskManager.getIns().initWhiteDragonTask(param1);
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("UPDATE_MAIN");
      }
      
      override protected function commitBack(param1:Object) : void
      {
         super.commitBack(param1);
         if(Boolean(commitCallBack))
         {
            commitCallBack(param1);
         }
      }
   }
}

