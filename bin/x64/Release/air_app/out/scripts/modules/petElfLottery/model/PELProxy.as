package modules.petElfLottery.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.PetHorseManager;
   import localfix.LocalLotteryUI;
   import models.proxys.RequestProxy;
   
   public class PELProxy extends RequestProxy
   {
      
      public static const NAME:String = "PELProxy";
      
      private var isBatch:Boolean;
      
      public function PELProxy(param1:String = null, param2:Object = null)
      {
         super("PELProxy",param2);
         LocalLotteryUI.boot(this);
      }
      
      public function selectReward(param1:Object) : void
      {
         if(!LocalLotteryUI.begin(this))
         {
            return;
         }
         LocalLotteryUI.request(this,"scene.petHandler.choosePetElfLotteryWish",param1,this.selectRewardBack);
      }
      
      private function selectRewardBack(param1:Object) : void
      {
         trace(param1);
         PetHorseManager.getIns().updatePetElfLotterIndex(param1);
         facade.sendNotification("SELECT_REWARD");
      }
      
      public function getReward(param1:Object, param2:Boolean = false) : void
      {
         if(!LocalLotteryUI.begin(this))
         {
            return;
         }
         this.isBatch = param2;
         LocalLotteryUI.request(this,"scene.petHandler.petElfLottery",param1,this.getRewardBack);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         if(!isBatch)
         {
            this.updateSaveData(param1);
         }
         else
         {
            facade.sendNotification("CMD_CONSUME_ITEM",param1);
            facade.sendNotification("CMD_GIVE_ITEM",param1);
         }
         EveryDaySetting.getIns().initData(param1);
         PetHorseManager.getIns().updatePetElfLotterIndex(param1);
         facade.sendNotification("GET_REWARD");
      }
   }
}

