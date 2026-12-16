package modules.activityAlone.model
{
   import com.ywxgame.models.manager.RechargeManager;
   import models.proxys.RequestProxy;
   
   public class ActivityAloneProxy extends RequestProxy
   {
      
      public static const NAME:String = "RechargeProxy";
      
      public function ActivityAloneProxy(param1:String = null, param2:Object = null)
      {
         super("RechargeProxy",param2);
      }
      
      public function getReward(param1:Object) : void
      {
         var data:Object = param1;
         againSure(214).backFunction = (function():*
         {
            var backFunction:Function;
            return backFunction = function():void
            {
               sendMessage("scene.activityHandler.getRechargeActivityReward",getRewardBack,data);
            };
         })();
      }
      
      private function getRewardBack(param1:Object) : void
      {
         RechargeManager.getIns().update(param1.rechargeActivity);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         facade.sendNotification("UPDATE_RECHARGE");
         facade.sendNotification("UPDATE_LIGHT_EFFECT");
      }
   }
}

