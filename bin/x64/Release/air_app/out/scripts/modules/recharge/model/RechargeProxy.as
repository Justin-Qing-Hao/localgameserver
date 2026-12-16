package modules.recharge.model
{
   import com.ywxgame.models.manager.RechargeManager;
   import flash.utils.setTimeout;
   import models.proxys.RequestProxy;
   
   public class RechargeProxy extends RequestProxy
   {
      
      public static const NAME:String = "RechargeProxy";
      
      public function RechargeProxy(param1:String = null, param2:Object = null)
      {
         super("RechargeProxy",param2);
      }
      
      public function getReward(param1:Object) : void
      {
         var tipId:int;
         var data:Object = param1;
         if(data.name == "rechargeYuanbao2")
         {
            sendMessage("scene.activityHandler.useRechargePoint",getRewardBack2,{});
            return;
         }
         tipId = int(data["tipId"] || 214);
         againSure(tipId).backFunction = (function():*
         {
            var backFunction:Function;
            return backFunction = function():void
            {
               if(data.draw)
               {
                  sendMessage("scene.activityHandler.drawRechagreDay",getRewardDrawBack,data);
               }
               else
               {
                  sendMessage("scene.activityHandler.getRechargeActivityReward",getRewardBack,data);
               }
            };
         })();
      }
      
      private function getRewardDrawBack(param1:Object) : void
      {
         var data:Object = param1;
         RechargeManager.getIns().rechargeDrawData = data.rechargeDrawDay;
         facade.sendNotification("UPDATE_REWARD_DATA",data);
         setTimeout(function():void
         {
            getRewardBack(data);
         },1500);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         RechargeManager.getIns().update(param1.rechargeActivity);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         facade.sendNotification("UPDATE_RECHARGE");
         facade.sendNotification("UPDATE_LIGHT_EFFECT");
      }
      
      private function getRewardBack2(param1:Object) : void
      {
         RechargeManager.getIns().initData(param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         facade.sendNotification("UPDATE_RECHARGE");
         facade.sendNotification("UPDATE_LIGHT_EFFECT");
      }
   }
}

