package modules.monsterCardLottery.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import models.proxys.RequestProxy;
   
   public class MCLProxy extends RequestProxy
   {
      
      public static const NAME:String = "MCLProxy";
      
      public function MCLProxy(param1:String = null, param2:Object = null)
      {
         super("MCLProxy",param2);
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.monsterCardHandler.lottery",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("UPDATE_ITEM");
      }
   }
}

