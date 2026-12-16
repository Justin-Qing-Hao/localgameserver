package modules.giftBag.model
{
   import com.ywxgame.models.manager.ActivityManager;
   import com.ywxgame.models.manager.GiftBagManager;
   import localfix.LocalActivityUI;
   import models.proxys.RequestProxy;
   
   public class GiftBagProxy extends RequestProxy
   {
      
      public static const NAME:String = "GiftBagProxy";
      
      public static var springGiftId:int = 0;
      
      public static var duanWuGiftId:int = 0;
      
      public static var isShare:Boolean;
      
      public static var ids:Array = [];
      
      public function GiftBagProxy(param1:String = null, param2:Object = null)
      {
         super("GiftBagProxy",param2);
      }
      
      public static function get hasGet() : Boolean
      {
         return LocalActivityUI.hasGift();
      }
      
      public static function get hasSpringGift() : Boolean
      {
         return ActivityManager.getIns().getRewardNum(springGiftId) == -1;
      }
      
      public static function get hasDuanWuGift() : Boolean
      {
         return ActivityManager.getIns().getRewardNum(duanWuGiftId) == -1;
      }
      
      public static function get hasHelpFightGift() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [347];
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            if(ActivityManager.getIns().getRewardNum(_loc1_[_loc2_]) > 0)
            {
               return false;
            }
            _loc2_++;
         }
         return true;
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getActivityReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         ActivityManager.getIns().updateRewardNum(param1);
         ActivityManager.getIns().pushDataOther(param1.activeId,param1.activeInfo);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function makeCakeItem(param1:Object) : void
      {
         sendMessage("scene.activityHandler.makeCake",backMakeCakeItem,param1);
      }
      
      private function backMakeCakeItem(param1:Object) : void
      {
         this.updateSaveData(param1);
         GiftBagManager.getIns().initData(param1);
         facade.sendNotification("GIFT_UPDATE");
         var _loc3_:Object = param1.makeCake;
         var _loc2_:int = int(_loc3_.isEnd || 0);
         if(_loc2_ == 0)
         {
            alert(0,"制作成功");
         }
         else
         {
            alert(0,"点亮成功");
         }
      }
      
      public function makeCakeReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getCakeReward",backMakeCakeReward,param1);
      }
      
      private function backMakeCakeReward(param1:Object) : void
      {
         this.updateSaveData(param1);
         GiftBagManager.getIns().initData(param1);
         facade.sendNotification("GIFT_UPDATE");
      }
   }
}

