package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   
   public class EveryDaySetting extends DataManager
   {
      
      public var boCakeCnt:int = 0;
      
      public var activePoint:int = 0;
      
      public var landformChallengeCnt:int = 0;
      
      public var guessNum:int = 0;
      
      public var wateringFreeNum:int = 0;
      
      public var killPestCnt:int = 0;
      
      public var feedDayNum_0:int = 0;
      
      public var feedDayNum_1:int = 0;
      
      public var dragonBoatFreeNum:int = 0;
      
      public var cloudLadderCount:int = 0;
      
      public var jumpFreeNum:int = 0;
      
      public var teachFreeNum:int = 0;
      
      public var climbFreeNum:int = 0;
      
      public var cheerFreeNum:int = 0;
      
      public var dungeonActivityCnt:int = 0;
      
      public var double11LotteryCnt:int = 0;
      
      public var addDouble11LotteryCnt:int = 0;
      
      public var petDungeonResetCnt:int = 0;
      
      public var userMazeSaveCnt:int = 0;
      
      public var userMazeYuanbao:int = 0;
      
      public var userMazeMoney:int = 0;
      
      public var tongtianRiverEscortNum:int = 0;
      
      public var tongtianRiverRobNum:int = 0;
      
      public var tongtianRiverHireNum:int = 0;
      
      public var tongtianRiverEscortRefreshNum:int = 0;
      
      public var tongtianHireApply:int = 0;
      
      public var apprenticeCnt:int = 0;
      
      public var giveLessonCnt:int = 0;
      
      public var personFreeLearnNum:int = 0;
      
      public var personPayLearnNum:int = 0;
      
      public var leaveWordFreeNum:int = 0;
      
      public var criticiseTop1:int = 0;
      
      public var guessRight:int = 0;
      
      public var guessRewardTime:Number = 0;
      
      public var valentineDayDailyRewardTime:Number = 0;
      
      public var valentineDayCodeTime:Number = 0;
      
      public var leagueSellItemCnt:Number = 0;
      
      public var leagueBuyItemCnt:Number = 0;
      
      public var formationResetNum:Number = 0;
      
      public var formation2ResetNum:Number = 0;
      
      public var unionMoneyBuyMaxDayNum:Number = 0;
      
      public var puzzleCnt:Number = 0;
      
      public var puzzleFreeComplete:Number = 0;
      
      public var redPacketFreeGiftDayNum:Number = 0;
      
      public var runeResetNum:Number = 0;
      
      public var fairyRefreshDayNum:Number = 0;
      
      public var fairySendDayNum:Number = 0;
      
      public var criticise:Object = {};
      
      public var livenessReward:Object = {};
      
      public var welfare:Object = {};
      
      public var monsterCardLottery:Object = {};
      
      public var dungeonTreasure:Object = {};
      
      public var petElfLottery:Object = {};
      
      public var resetActivityReward:Object = {};
      
      public var greetCard:Object = {};
      
      public var greetCard2Cnt:int = 0;
      
      public var fairyRefreshTicketDayNum:Number = 0;
      
      public var blackMarketTicketNum:Number = 0;
      
      public var blackMarketTicketNum_activity:Number = 0;
      
      public var meWaterOtherUid:Object;
      
      public var treePlantingGameCnt:Number = 0;
      
      public var eliteSweep:Number = 0;
      
      public var dailyQuestCnt:Number = 0;
      
      public var addPetPvpM:Number = 0;
      
      public var renameFriend:Number = 0;
      
      public var yearGet:Object;
      
      protected var value:Object;
      
      public function EveryDaySetting()
      {
         super();
      }
      
      public static function getIns() : EveryDaySetting
      {
         return Singleton.getIns(EveryDaySetting);
      }
      
      public function initData(param1:Object) : void
      {
         this.value = param1;
         setData("boCakeCnt");
         setData("activePoint");
         setData("landformChallengeCnt");
         setData("guessNum");
         setData("livenessReward");
         setData("wateringFreeNum");
         setData("welfare");
         setData("killPestCnt");
         setData("feedDayNum_0");
         setData("feedDayNum_1");
         setData("dragonBoatFreeNum");
         setData("cloudLadderCount");
         setData("jumpFreeNum");
         setData("teachFreeNum");
         setData("climbFreeNum");
         setData("cheerFreeNum");
         setData("dungeonActivityCnt");
         setData("double11LotteryCnt");
         setData("addDouble11LotteryCnt");
         setData("petDungeonResetCnt");
         setData("userMazeSaveCnt");
         setData("userMazeYuanbao");
         setData("userMazeMoney");
         setData("criticise");
         setData("monsterCardLottery");
         setData("tongtianRiverEscortNum");
         setData("tongtianRiverRobNum");
         setData("tongtianRiverHireNum");
         setData("tongtianRiverEscortRefreshNum");
         setData("tongtianHireApply");
         setData("apprenticeCnt");
         setData("leaveWordFreeNum");
         setData("giveLessonCnt");
         setData("personFreeLearnNum");
         setData("personPayLearnNum");
         setData("criticiseTop1");
         setData("guessRight");
         setData("guessRewardTime");
         setData("valentineDayDailyRewardTime");
         setData("valentineDayCodeTime");
         setData("leagueSellItemCnt");
         setData("leagueBuyItemCnt");
         setData("formationResetNum");
         setData("formation2ResetNum");
         setData("unionMoneyBuyMaxDayNum");
         setData("puzzleCnt");
         setData("puzzleFreeComplete");
         setData("redPacketFreeGiftDayNum");
         setData("runeResetNum");
         setData("fairyRefreshDayNum");
         setData("fairySendDayNum");
         setData("petElfLottery");
         setData("resetActivityReward");
         setData("greetCard");
         setData("greetCard2Cnt");
         setData("fairyRefreshTicketDayNum");
         setData("blackMarketTicketNum");
         setData("blackMarketTicketNum_activity");
         setData("meWaterOtherUid");
         setData("treePlantingGameCnt");
         setData("eliteSweep");
         setData("dailyQuestCnt");
         setData("addPetPvpM");
         setData("yearGet");
         setData("renameFriend");
         setDataOther("dungeonTreasure");
      }
      
      protected function setData(param1:String) : void
      {
         if(value.hasOwnProperty("everyDaySetting") && value.everyDaySetting[param1] != null)
         {
            this[param1] = value.everyDaySetting[param1];
         }
      }
      
      protected function setDataOther(param1:String) : void
      {
         if(value.hasOwnProperty(param1) && value[param1] != null)
         {
            this[param1] = value[param1];
         }
      }
   }
}

