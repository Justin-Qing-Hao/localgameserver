package modules.speedDevelop.model
{
   import com.ywxgame.models.manager.ActivityManager;
   import com.ywxgame.models.manager.RechargeManager;
   import models.vo.module.SpeedDevelopVo;
   import modules.double11.model.Double11Proxy;
   import modules.utils.Unify;
   
   public class SDProxy extends Double11Proxy
   {
      
      public static const NAME:String = "SDProxy";
      
      private static var vo:SpeedDevelopVo;
      
      public function SDProxy(param1:String = null, param2:Object = null)
      {
         super("SDProxy",param2);
      }
      
      public static function getSDVo() : SpeedDevelopVo
      {
         if(!vo)
         {
            vo = Unify.vo(1,"SpeedDevelop");
         }
         return vo;
      }
      
      public function getRechargeReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getRechargeActivityReward",getRechargeRewardBack,param1);
      }
      
      private function getRechargeRewardBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         RechargeManager.getIns().update(param1.rechargeActivity);
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("UPDATE_RED");
      }
      
      public function getGift() : void
      {
         var _loc1_:Object = {
            "giftId":vo.welfareId,
            "giftKey":"SpeedDevelop"
         };
         sendMessage("scene.activityHandler.getActFreeGift",getGiftBack,_loc1_);
      }
      
      private function getGiftBack(param1:Object) : void
      {
         ActivityManager.getIns().updateData(param1);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_ITEM");
      }
   }
}

