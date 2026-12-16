package modules.timeBoat.model
{
   import com.wdcgame.engine.model.LevelRecordVO;
   import com.ywxgame.models.manager.DTManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.EveryWeekSetting;
   import com.ywxgame.models.manager.WBManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TimeEnergyVo;
   
   public class TimeBoatProxy extends RequestProxy
   {
      
      public static const NAME:String = "TimeBoatProxy";
      
      public static var energyOfflineDay:int = 0;
      
      public function TimeBoatProxy(param1:String = null, param2:Object = null)
      {
         super("TimeBoatProxy",param2);
      }
      
      public function buy(param1:Object) : void
      {
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:LevelRecordVO = null;
         var _loc2_:Object = {
            "dungeonId":0,
            "energyId":0
         };
         var _loc6_:TimeEnergyVo = param1 as TimeEnergyVo;
         if(_loc6_.type == 0)
         {
            _loc4_ = _loc6_.dungeonId.split(";");
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc3_ = ItemVoManager.getIns().getLevelRecordById(_loc4_[_loc5_]);
               if(_loc3_.dailyCount > 0)
               {
                  _loc2_.dungeonId = _loc3_.id;
                  _loc2_.energyId = _loc6_.id;
                  break;
               }
               _loc5_++;
            }
            sendMessage("scene.activityHandler.copyBuyCountByEnergy",buyBack,_loc2_);
         }
         else if(_loc6_.type == 1)
         {
            _loc2_.energyId = _loc6_.id;
            sendMessage("scene.activityHandler.buyLandformChallengeCnt",buyBack1,_loc2_);
         }
         else if(_loc6_.type == 2)
         {
            _loc2_.energyId = _loc6_.id;
            sendMessage("scene.activityHandler.buyDemonTowerCnt",buyBack2,_loc2_);
         }
         else if(_loc6_.type == 4)
         {
            _loc2_.energyId = _loc6_.id;
            sendMessage("scene.activityHandler.buyDungeonTreasureCnt",buyBack4,_loc2_);
         }
      }
      
      private function buyBack(param1:Object) : void
      {
         doSameData(param1);
         var _loc2_:LevelRecordVO = ItemVoManager.getIns().getLevelRecordById(param1.dungeon.id);
         _loc2_.dailyCount = param1.dungeon.dailyCount;
         facade.sendNotification("UPDATE_MONEY");
      }
      
      private function buyBack1(param1:Object) : void
      {
         doSameData(param1);
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("UPDATE_MONEY");
      }
      
      private function buyBack2(param1:Object) : void
      {
         doSameData(param1);
         DTManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_MONEY");
      }
      
      private function buyBack3(param1:Object) : void
      {
         doSameData(param1);
         WBManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_MONEY");
      }
      
      private function buyBack4(param1:Object) : void
      {
         doSameData(param1);
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("UPDATE_MONEY");
      }
      
      private function doSameData(param1:Object) : void
      {
         alert(0,"兑换成功");
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         EveryWeekSetting.getIns().initData(param1);
      }
      
      public function getTimeGift(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getTimeGift",getTimeGiftBack,param1);
      }
      
      private function getTimeGiftBack(param1:Object) : void
      {
         alert(0,"领取成功");
         energyOfflineDay = 0;
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
      }
   }
}

