package modules.redPacket.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.RechargeManager;
   import com.ywxgame.models.manager.RedPacketManager;
   import models.proxys.RequestProxy;
   
   public class RedPacketProxy extends RequestProxy
   {
      
      public static const NAME:String = "RedPacketProxy";
      
      public var isMoreOpen:Boolean = false;
      
      public function RedPacketProxy(param1:String = null, param2:Object = null)
      {
         super("RedPacketProxy",param2);
      }
      
      public function getRedGift(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getRedPacketReward",getRedGiftBack,param1);
      }
      
      private function getRedGiftBack(param1:Object) : void
      {
         if(param1.type == 0)
         {
            EveryDaySetting.getIns().initData(param1);
         }
         else if(param1.type == 1)
         {
            RechargeManager.getIns().complete(param1.rechargeActivity.id);
         }
         else if(param1.type == 2)
         {
            RedPacketManager.getIns().initData(param1);
         }
         if(this.isMoreOpen)
         {
            facade.sendNotification("CMD_GIVE_ITEM",param1);
         }
         else
         {
            this.updateSaveData(param1);
         }
      }
   }
}

