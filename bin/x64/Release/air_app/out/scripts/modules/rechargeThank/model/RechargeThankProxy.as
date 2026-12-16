package modules.rechargeThank.model
{
   import com.ywxgame.models.manager.RechargeManager;
   import models.proxys.RequestProxy;
   import modules.recharge.model.RechargeProxy;
   import modules.shop.model.ShopProxy;
   
   public class RechargeThankProxy extends RequestProxy
   {
      
      public static const NAME:String = "RechargeThankProxy";
      
      private var superData:Object;
      
      public function RechargeThankProxy(param1:String = null, param2:Object = null)
      {
         super("RechargeThankProxy",param2);
      }
      
      public function getReward(param1:Object) : void
      {
         var _loc2_:RechargeProxy = new RechargeProxy();
         _loc2_.getReward(param1);
      }
      
      public function buy(param1:Object) : void
      {
         var _loc2_:ShopProxy = new ShopProxy();
         _loc2_.buy(param1);
      }
      
      public function everyDayReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getRechargeLandingReward",everyDayRewardBack,param1);
      }
      
      private function everyDayRewardBack(param1:Object) : void
      {
         RechargeManager.getIns().initData(param1);
         this.updateSaveData(param1);
      }
      
      public function getConsumeGift(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getConsumeGift",getConsumeGiftBack,param1);
      }
      
      private function getConsumeGiftBack(param1:Object) : void
      {
         RechargeManager.getIns().initData(param1);
         this.updateSaveData(param1);
      }
      
      public function getRewardSuper() : void
      {
         var _loc1_:Object = RechargeManager.getIns().superParam;
         superData = null;
         if(_loc1_)
         {
            sendMessageRewardSuper(_loc1_);
         }
      }
      
      private function sendMessageRewardSuper(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getRechargeActivityReward",getRewardSuperBack,param1);
      }
      
      private function getRewardSuperBack(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         RechargeManager.getIns().update(param1.rechargeActivity);
         if(superData == null)
         {
            superData = param1;
         }
         else
         {
            _loc4_ = 0;
            while(_loc4_ < superData.give.length)
            {
               _loc3_ = 0;
               while(_loc3_ < param1.give.length)
               {
                  if(superData.give[_loc4_].subType == param1.give[_loc3_].subType)
                  {
                     superData.give[_loc4_].count += param1.give[_loc3_].count;
                  }
                  _loc3_++;
               }
               _loc4_++;
            }
         }
         var _loc2_:Object = RechargeManager.getIns().superParam;
         if(_loc2_)
         {
            sendMessageRewardSuper(_loc2_);
         }
         else
         {
            this.updateSaveData(superData);
            facade.sendNotification("UPDATE_ITEM");
         }
      }
   }
}

