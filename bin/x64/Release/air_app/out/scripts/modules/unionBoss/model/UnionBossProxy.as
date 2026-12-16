package modules.unionBoss.model
{
   import com.ywxgame.models.manager.EveryWeekSetting;
   import com.ywxgame.models.manager.UnionManager;
   import controllers.battle.union.HandUnionBossInfoCmd;
   import flash.utils.getTimer;
   import models.managers.CommandModelManager;
   import models.proxys.RequestProxy;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   
   public class UnionBossProxy extends RequestProxy
   {
      
      public static const NAME:String = "UnionBossProxy";
      
      private var pNum:int;
      
      private var time:ITime;
      
      private var rankData:Object = {};
      
      private var logData:Object;
      
      public function UnionBossProxy(param1:String = null, param2:Object = null)
      {
         super("UnionBossProxy",param2);
         time = TimeFactory.getIns().createTime("pkTime","down");
         time.setTimeStart(UnionManager.getIns().myUnionInfo.remainTime / 1000);
      }
      
      public static function get fightWeek() : String
      {
         return "星期六";
      }
      
      public function setTime(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.changeBossCopySetting",setTimeBack,param1);
      }
      
      private function setTimeBack(param1:Object) : void
      {
         UnionManager.getIns().initMyUnion(param1);
         facade.sendNotification("UPDATE_UNBOSS_DATA");
      }
      
      public function readyFight() : void
      {
         if(time.time > 0 && time.time < 600)
         {
            HandUnionBossInfoCmd.startTime = time.time + 2;
            HandUnionBossInfoCmd.lastTime = getTimer() / 1000;
            CommandModelManager.goToBattle(800100,1,false,1,null);
            facade.sendNotification("CHAT_OPEN_CLOSE",0);
         }
         UnionManager.getIns().myUnionInfo.remainTime;
      }
      
      public function apply(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.applyBossCopy",applyBack,param1);
      }
      
      private function applyBack(param1:Object) : void
      {
         EveryWeekSetting.getIns().initData(param1);
         UnionManager.getIns().initMyUnion(param1);
         facade.sendNotification("UPDATE_UNBOSS_DATA");
         alert(356);
      }
      
      public function applyTicket(param1:Object) : void
      {
         sendMessage("scene.leagueHandler.applyBossCopyWithTicket",applyTicketBack,param1);
      }
      
      private function applyTicketBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         applyBack(param1);
      }
      
      public function goFight(param1:Object) : void
      {
         pNum = param1.pNum;
         HandUnionBossInfoCmd.Clear();
         sendMessage("league.leagueHandler.challengeBoss",goFightBack,param1);
      }
      
      private function goFightBack(param1:Object) : void
      {
         facade.sendNotification("CHAT_OPEN_CLOSE",0);
         facade.sendNotification("CLOSE_MODULE");
         facade.sendNotification("CLOSE_UNION");
         trace(param1);
         HandUnionBossInfoCmd.buildResponse(param1);
      }
      
      public function getRank(param1:Object) : void
      {
         var getRank:*;
         var data:Object = param1;
         if(rankData.hasOwnProperty(data.bossId))
         {
            this.getRankBack(rankData[data.bossId]);
         }
         else
         {
            getRank = function(param1:Object):void
            {
               rankData[data.bossId] = param1;
               getRankBack(rankData[data.bossId]);
            };
            sendMessage("scene.leagueHandler.getBossCopyRank",getRank,data);
         }
      }
      
      private function getRankBack(param1:Object) : void
      {
         facade.sendNotification("scene.leagueHandler.getBossCopyRank",param1);
      }
      
      public function getLog(param1:Object) : void
      {
         if(logData)
         {
            this.getLogack(logData);
         }
         else
         {
            sendMessage("scene.leagueHandler.getBossCopyReport",getLogack,param1);
         }
      }
      
      private function getLogack(param1:Object) : void
      {
         logData = param1;
         facade.sendNotification("scene.leagueHandler.getBossCopyReport",param1);
      }
      
      override public function onRemove() : void
      {
         TimeFactory.getIns().removeTime("pkTime");
      }
   }
}

