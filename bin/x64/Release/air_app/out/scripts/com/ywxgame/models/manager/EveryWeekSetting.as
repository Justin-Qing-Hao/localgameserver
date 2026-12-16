package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   
   public class EveryWeekSetting extends DataManager
   {
      
      public var devote:Object = {};
      
      public var timeEnergy:Object = {};
      
      public var applyForArenaTime:Number = 0;
      
      public var arenaWinNumCurr:Number = 0;
      
      public var arenaSetting:Object = {
         "week":{},
         "rewardTime":0
      };
      
      public var petArenaWinNumCurr:Number = 0;
      
      public var petArenaSetting:Object = {
         "week":{},
         "rewardTime":0
      };
      
      public var applyForPetArenaTime:Number = 0;
      
      public var activePoint:int = 0;
      
      public var livenessReward:Object = {};
      
      public var leagueBossCopyCnt:Number = 0;
      
      public var mazeCnt:Number = 0;
      
      public var rewardMazeCnt:Number = 0;
      
      public var mazeReward:Object = {};
      
      public var gardenProtectCnt:Number = 0;
      
      public var teacherChallengeWeekNum:int = 0;
      
      public var studentChallengeWeekNum:int = 0;
      
      public var spacePoint:int = 0;
      
      public var wish:Object = {};
      
      public var resetActivityReward:Object = {};
      
      public var buffCopy:Object = {};
      
      protected var value:Object;
      
      public function EveryWeekSetting()
      {
         super();
      }
      
      public static function getIns() : EveryWeekSetting
      {
         return Singleton.getIns(EveryWeekSetting);
      }
      
      public function initData(param1:Object) : void
      {
         this.value = param1;
         setData("devote");
         setData("timeEnergy");
         setData("applyForArenaTime");
         setData("arenaWinNumCurr");
         setData("arenaSetting");
         setData("activePoint");
         setData("livenessReward");
         setData("petArenaWinNumCurr");
         setData("petArenaSetting");
         setData("applyForPetArenaTime");
         setData("leagueBossCopyCnt");
         setData("mazeCnt");
         setData("rewardMazeCnt");
         setData("gardenProtectCnt");
         setData("mazeReward");
         setData("wish");
         setData("teacherChallengeWeekNum");
         setData("studentChallengeWeekNum");
         setData("resetActivityReward");
         setData("spacePoint");
         setData("buffCopy");
      }
      
      protected function setData(param1:String) : void
      {
         if(value.hasOwnProperty("everyWeekSetting") && value.everyWeekSetting.hasOwnProperty(param1))
         {
            this[param1] = value.everyWeekSetting[param1];
         }
      }
      
      override public function removeData() : void
      {
         super.removeData();
         arenaSetting = {
            "week":{},
            "rewardTime":0
         };
         petArenaSetting = {
            "week":{},
            "rewardTime":0
         };
      }
   }
}

