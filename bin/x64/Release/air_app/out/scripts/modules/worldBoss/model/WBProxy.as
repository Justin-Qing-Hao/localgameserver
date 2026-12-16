package modules.worldBoss.model
{
   import com.ywxgame.models.manager.WBManager;
   import models.proxys.RequestProxy;
   
   public class WBProxy extends RequestProxy
   {
      
      public static const NAME:String = "WBProxy";
      
      private static var infoData:Object = {};
      
      private var bossId:int;
      
      public function WBProxy(param1:String = null, param2:Object = null)
      {
         super("WBProxy",param2);
      }
      
      public function getRoomList(param1:Object, param2:int) : void
      {
         var _loc3_:String = null;
         param1["type"] = param2;
         countdown = 9;
         bossId = param1.bossId;
         if(param2 == -1)
         {
            sendMessage("scene.worldBossHandler.getWorldBossRoomList",getRoomListBack,param1);
         }
         else
         {
            _loc3_ = WBManager.getIns().getTimeNameById(bossId);
            if(getTimerCountDown(_loc3_,countdown).time == countdown)
            {
               sendMessage("scene.worldBossHandler.getWorldBossRoomList",getRoomListBack,param1);
            }
            else if(infoData[bossId])
            {
               getRoomListBack(infoData[bossId]);
            }
         }
      }
      
      private function getRoomListBack(param1:Object) : void
      {
         if(param1.hasOwnProperty("rooms"))
         {
            infoData[bossId] = param1;
            WBManager.getIns().setRoomData(param1);
            facade.sendNotification("UPDATE_ROOM");
         }
      }
      
      public function buyCount() : void
      {
         var _loc1_:Object = {"money":WBManager.getIns().helpVo.challengeTicket};
         _loc1_.route = "scene.worldBossHandler.buyWorldBossCnt";
         _loc1_.dungeonName = "世界BOSS";
         _loc1_.cb = buyCountBack;
         facade.sendNotification("CMD_BUY_BATTLE_COUNT",_loc1_);
      }
      
      private function buyCountBack(param1:Object) : void
      {
         WBManager.getIns().updateCount(param1.worldBoss);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_NUM");
         alert(0,"购买成功");
      }
   }
}

