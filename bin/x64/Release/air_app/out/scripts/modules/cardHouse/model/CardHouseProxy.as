package modules.cardHouse.model
{
   import com.ywxgame.models.manager.CardHouseManager;
   import models.proxys.RequestProxy;
   
   public class CardHouseProxy extends RequestProxy
   {
      
      public static const NAME:String = "CardHouseProxy";
      
      private static var releaseData:Object;
      
      public function CardHouseProxy(param1:String = null, param2:Object = null)
      {
         super("CardHouseProxy",param2);
      }
      
      public function upgrade(param1:Object) : void
      {
         sendMessage("scene.cardHandler.upgrade",upgradeBack,param1);
      }
      
      private function upgradeBack(param1:Object) : void
      {
         var _loc2_:String = param1.give[0].data.level == 1 ? "激活成功" : "进阶成功";
         alert(0,_loc2_);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         CardHouseManager.getIns().initCardData();
         facade.sendNotification("UPDATE_CARD");
         CardHouseManager.getIns().initData(param1);
      }
      
      public function getReleaseData(param1:Object) : void
      {
         this.sendMessage("scene.cardHandler.getPublishLandform",this.getReleaseDataBack,param1);
      }
      
      private function getReleaseDataBack(param1:Object) : void
      {
         releaseData = param1;
         CardHouseManager.getIns().initReleaseData(releaseData);
         facade.sendNotification("DATA_INIT_COMPLETE");
      }
      
      public function getFightLogData(param1:Object) : void
      {
         sendMessage("scene.cardHandler.getLandformLog",backFightLog,param1);
      }
      
      private function backFightLog(param1:Object) : void
      {
         facade.sendNotification("UPDATE_LOG",param1.rows);
      }
      
      public function buyBattle(param1:Object) : void
      {
         sendMessage("scene.cardHandler.activeLandformBooth",buyBattleBack,param1);
      }
      
      private function buyBattleBack(param1:Object) : void
      {
         alert(0,"启用成功");
         CardHouseManager.getIns().pushBoothData(param1.landformBooth);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_BATTLE");
      }
      
      public function buyMap(param1:Object) : void
      {
         sendMessage("scene.cardHandler.activeLandform",buyMapBack,param1);
      }
      
      private function buyMapBack(param1:Object) : void
      {
         alert(0,"购买成功");
         CardHouseManager.getIns().pushMapData(param1.landform);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_MAP");
      }
      
      public function releaseBattle(param1:Object) : void
      {
         sendMessage("scene.cardHandler.publishLandform",releaseBattleBack,param1);
      }
      
      private function releaseBattleBack(param1:Object) : void
      {
         CardHouseManager.getIns().initData(param1);
         alert(0,"已保存为本地发布记录");
      }
      
      public function createBattle(param1:Object) : void
      {
         if(!CardHouseManager.getIns().checkMapById(param1.landformId))
         {
            alert(304);
            return;
         }
         if(!CardHouseManager.getIns().checkHasCard())
         {
            alert(305);
            return;
         }
         facade.sendNotification("CLOSE_MODULE");
         facade.sendNotification("CMD_CreateCbwEditer",param1);
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.cardHandler.getReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         if(param1.give)
         {
            updateSaveData(param1);
            CardHouseManager.getIns().initData(param1);
            facade.sendNotification("UPDATE_REWARD");
         }
      }
   }
}

