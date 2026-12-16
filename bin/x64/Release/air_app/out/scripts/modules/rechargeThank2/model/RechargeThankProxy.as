package modules.rechargeThank2.model
{
   import com.ywxgame.models.manager.RechargeManager;
   import models.proxys.RequestProxy;
   import modules.recharge.model.RechargeProxy;
   import modules.shop.model.ShopProxy;
   
   public class RechargeThankProxy extends RequestProxy
   {
      
      public static const NAME:String = "RechargeThankProxy";
      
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
   }
}

