package modules.loginReward.model
{
   import com.ywxgame.models.manager.ActivityManager;
   import com.ywxgame.models.manager.LoginRewardManager;
   import com.ywxgame.models.manager.LoginRewardOtherManager;
   import com.ywxgame.models.manager.LoginRewardOtherUserManager;
   import com.ywxgame.models.manager.RechargeManager;
   import models.proxys.RequestProxy;
   
   public class LoginRewardProxy extends RequestProxy
   {
      
      public static const NAME:String = "LoginRewardProxy";
      
      public function LoginRewardProxy(param1:String = null, param2:Object = null)
      {
         super("LoginRewardProxy",param2);
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getLandingReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         LoginRewardManager.getIns().initData(param1.landingReward);
         getSameBack(param1);
      }
      
      public function getRewardOther(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getLandingRewardOther",getRewardOtherBack,param1);
      }
      
      private function getRewardOtherBack(param1:Object) : void
      {
         LoginRewardOtherManager.getIns().initData(param1.landingReward);
         getSameBack(param1);
      }
      
      public function getRewardOtherTicket(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getLandingRewardOther_ticket",getRewardOtherTicketBack,param1);
      }
      
      private function getRewardOtherTicketBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         getRewardOtherBack(param1);
      }
      
      public function getRewardOtherUserTicket(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getLandingRewardOtherUser_ticket",getRewardOtherUserTicketBack,param1);
      }
      
      private function getRewardOtherUserTicketBack(param1:Object) : void
      {
         getRewardOtherUserBack(param1);
      }
      
      private function getSameBack(param1:Object) : void
      {
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("UPDATE_LIGHT_EFFECT");
      }
      
      public function getRewardOtherUser(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getLandingRewardOtherUser",getRewardOtherUserBack,param1);
      }
      
      private function getRewardOtherUserBack(param1:Object) : void
      {
         LoginRewardOtherUserManager.getIns().initData(param1.landingReward);
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("UPDATE_LIGHT_EFFECT");
         this.updateSaveData(param1);
      }
      
      public function getRewardOtherUserItem(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getExtraActivityReward",getRewardOtherUserItemBack,param1);
      }
      
      private function getRewardOtherUserItemBack(param1:Object) : void
      {
         ActivityManager.getIns().pushDataOther(param1.activeId,param1.activeInfo);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("UPDATE_LIGHT_EFFECT");
         alert(396);
      }
      
      public function getChildMoneyReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getRechargeActivityReward",getActivityRewardBack,param1);
      }
      
      private function getActivityRewardBack(param1:Object) : void
      {
         LoginRewardOtherUserManager.getIns().addChildMoney(param1.give[0].count);
         RechargeManager.getIns().update(param1.rechargeActivity);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      override public function buyShopBack(param1:Object) : void
      {
         super.buyShopBack(param1);
         LoginRewardOtherUserManager.getIns().addChildMoney(param1.give[0].count);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function getRewardGem(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getRechargeActivityReward",getRewardGemBack,param1);
      }
      
      private function getRewardGemBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         RechargeManager.getIns().update(param1.rechargeActivity);
         facade.sendNotification("UPDATE_ITEM");
      }
   }
}

