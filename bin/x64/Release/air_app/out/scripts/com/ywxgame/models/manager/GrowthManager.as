package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.TaskDataVo;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.vo.module.DailyTaskVo;
   import models.vo.module.GrowthHelperVo;
   import models.vo.module.HolidayWelfareTaskVo;
   import models.vo.module.HolidayWelfareVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.NewPlayerTaskVo;
   import modules.newPlayerTask.model.NewPlayerTaskProxy;
   import modules.utils.Unify;
   
   public class GrowthManager extends Singleton
   {
      
      private var data:Object;
      
      private var gcTaskRewards:Object = {};
      
      private var myLevel:int = 0;
      
      private var gcTaskExp:int = 0;
      
      private var gcTasklv:int = 1;
      
      public var gcTaskOverTime:Number = 0;
      
      private var open:Object;
      
      private var loginAct:Object;
      
      private var _helpVo:GrowthHelperVo;
      
      public function GrowthManager()
      {
         super();
      }
      
      public static function getIns() : GrowthManager
      {
         return Singleton.getIns(GrowthManager);
      }
      
      public function get helpVo() : GrowthHelperVo
      {
         if(!_helpVo)
         {
            _helpVo = Unify.vo(1,"GrowthHelper");
         }
         return _helpVo;
      }
      
      public function initData(param1:Object) : void
      {
         if(param1.hasOwnProperty("growthChallenge"))
         {
            data = param1.growthChallenge;
            gcTasklv = data.lv || 0;
            gcTaskExp = data.exp || 0;
            gcTaskRewards = data.rewards || {};
            gcTaskOverTime = data.endTime || 0;
            updateLevel();
         }
         if(param1.hasOwnProperty("loginAct"))
         {
            loginAct = param1.loginAct;
            trace(loginAct);
         }
      }
      
      public function get isMaxScore() : Boolean
      {
         return gcTaskExp >= helpVo.growthExpMax;
      }
      
      public function get isNewPlay() : Boolean
      {
         return helpVo.growthLandingReward == loginAct;
      }
      
      public function get isNewPlay3Month() : Boolean
      {
         var _loc1_:Number = DateModelManager.getIns().dateToMinSecond(GrowthManager.getIns().helpVo.growthChallengeTime);
         var _loc2_:Number = Unify.createRecordTime;
         return _loc2_ >= _loc1_;
      }
      
      public function addMoney(param1:int) : void
      {
         gcTaskExp += param1;
         updateLevel();
      }
      
      protected function updateLevel() : void
      {
         var _loc2_:Array = helpVo.oneGrowthMoney.split(";");
         var _loc1_:int = Unify.getExpIndex(_loc2_,gcTaskExp);
         myLevel = _loc1_;
         if(myLevel >= helpVo.levelMax)
         {
            myLevel = helpVo.levelMax;
         }
      }
      
      public function money() : int
      {
         return gcTaskExp;
      }
      
      public function get currLevel() : int
      {
         return myLevel;
      }
      
      public function getBgState(param1:int) : int
      {
         return myLevel >= param1 ? 1 : 2;
      }
      
      public function getHasReward(param1:int) : Boolean
      {
         return gcTaskRewards.hasOwnProperty(param1);
      }
      
      public function get hasRewardRed() : Boolean
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:HolidayWelfareVo = null;
         var _loc2_:Boolean = false;
         if(allRewardGet)
         {
            return false;
         }
         _loc5_ = 1;
         while(_loc5_ <= myLevel)
         {
            _loc3_ = 1;
            while(_loc3_ <= 2)
            {
               _loc1_ = _loc3_ * 1000 + _loc5_;
               _loc4_ = Unify.vo(_loc1_,"HolidayWelfare") as HolidayWelfareVo;
               if(_loc4_ && _loc4_.subType != "-1")
               {
                  _loc2_ = gcTaskRewards.hasOwnProperty(_loc1_);
                  if(_loc2_ == false)
                  {
                     if(getHasMoreWelfare(_loc3_))
                     {
                        return true;
                     }
                  }
               }
               _loc3_++;
            }
            _loc5_++;
         }
         return false;
      }
      
      public function get hasMoneyRed() : Boolean
      {
         if(allRewardGet)
         {
            return false;
         }
         var _loc2_:Array = TaskManager.getIns().holidayDatas;
         for each(var _loc1_:TaskDataVo in _loc2_)
         {
            if(_loc1_.status == 2)
            {
               return true;
            }
         }
         return false;
      }
      
      public function get allRewardGet() : Boolean
      {
         var _loc2_:Array = Unify.vos("HolidayWelfare");
         var _loc1_:int = Unify.objLength(gcTaskRewards || {});
         var _loc3_:int = int(_loc2_.length);
         if(!getHasMoreWelfare(2))
         {
            _loc3_ *= 0.5;
         }
         return _loc3_ == _loc1_;
      }
      
      public function getHasMoreWelfare(param1:int) : Boolean
      {
         return gcTasklv >= param1;
      }
      
      public function getLevelExp() : Object
      {
         var _loc5_:Array = helpVo.oneGrowthMoney.split(";");
         var _loc2_:int = Unify.getExpIndex(_loc5_,gcTaskExp);
         var _loc3_:int = int(_loc5_[_loc2_]);
         var _loc1_:int = gcTaskExp % _loc3_;
         var _loc6_:String = _loc1_ + "/" + _loc3_;
         var _loc4_:Number = _loc1_ / _loc3_;
         if(myLevel == helpVo.levelMax)
         {
            _loc6_ = "满级";
            _loc4_ = 1;
         }
         return {
            "level":myLevel,
            "show":_loc6_,
            "value":_loc4_
         };
      }
      
      public function getHolidayWelfareTaskVo(param1:int) : HolidayWelfareTaskVo
      {
         var _loc6_:HolidayWelfareTaskVo = null;
         var _loc5_:int = 0;
         var _loc3_:Array = TaskManager.getIns().holidayDatas;
         var _loc4_:Array = Unify.vos("HolidayWelfareTask");
         Unify.arraySortByParam(_loc4_,"id");
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc5_];
            if(_loc6_.id == param1)
            {
               if(_loc6_.nextTaskId == -1)
               {
                  return _loc6_;
               }
               for each(var _loc2_:TaskDataVo in _loc3_)
               {
                  if(_loc2_.id == param1)
                  {
                     if(_loc2_.status != 3)
                     {
                        return _loc6_;
                     }
                     param1 = _loc6_.nextTaskId;
                     break;
                  }
               }
            }
            _loc5_++;
         }
         return null;
      }
      
      public function get isLevelMax() : Boolean
      {
         return myLevel >= helpVo.levelMax;
      }
      
      public function getInitTask(param1:int) : Array
      {
         var _loc3_:int = param1 + 1;
         var _loc2_:String = helpVo.cloneToObject()["initTask_" + _loc3_];
         return _loc2_.split(";");
      }
      
      public function setButtonHide(param1:*) : Boolean
      {
         if(!isNewPlay)
         {
            var _loc2_:*;
            switch(param1)
            {
               case 0:
                  return true;
               case 2:
                  return true;
               case _loc2_ = param1,0:
                  addr0029:
                  if(red_0 == 2)
                  {
                     return true;
                  }
                  break;
               case 1:
                  addr003a:
                  if(red_1 == 2)
                  {
                     return true;
                  }
                  break;
               case 2:
                  addr004b:
                  if(red_2 == 2)
                  {
                     return true;
                  }
                  break;
               case 3:
                  addr005c:
                  if(red_3 == 2)
                  {
                     return true;
                  }
                  break;
               case 4:
                  addr006d:
                  if(red_4 == 2)
                  {
                     return true;
                  }
            }
            return false;
         }
         switch(param1)
         {
            case 0:
               §§goto(addr0029);
            case 1:
               §§goto(addr003a);
            case 2:
               §§goto(addr004b);
            case 3:
               §§goto(addr005c);
            case 4:
               §§goto(addr006d);
         }
         §§goto(addr00a1);
      }
      
      public function get redPoint() : Boolean
      {
         if(!isNewPlay)
         {
            if(red_1 == 1)
            {
               return true;
            }
            if(red_3 == 1)
            {
               return true;
            }
            if(red_4 == 1)
            {
               return true;
            }
            return false;
         }
         if(red_0 == 1)
         {
            return true;
         }
         if(red_1 == 1)
         {
            return true;
         }
         if(red_2 == 1)
         {
            return true;
         }
         if(red_3 == 1)
         {
            return true;
         }
         if(red_4 == 1)
         {
            return true;
         }
         return false;
      }
      
      public function get isClose() : Boolean
      {
         if(!isNewPlay)
         {
            if(red_1 == 2 && red_3 == 2 && red_4 == 2)
            {
               return true;
            }
            return false;
         }
         if(red_0 == 2 && red_1 == 2 && red_2 == 2 && red_3 == 2 && red_4 == 2)
         {
            return true;
         }
         return false;
      }
      
      public function get red_0() : int
      {
         var _loc1_:int = 8;
         var _loc3_:int = LoginRewardManager.getIns().day;
         var _loc2_:Boolean = LoginRewardManager.getIns().todayIsGetReward;
         if(_loc2_)
         {
            if(_loc3_ >= _loc1_)
            {
               return 2;
            }
            return 0;
         }
         return 1;
      }
      
      public function get red_1() : int
      {
         var _loc1_:int = 0;
         var _loc3_:TaskDataVo = null;
         var _loc2_:Number = overTime_1;
         if(_loc2_ < GameData.serverTime)
         {
            return 2;
         }
         _loc1_ = helpVo.buffTaskId;
         _loc3_ = TaskManager.getIns().getGrowthCollectTask(_loc1_);
         if(_loc3_)
         {
            return _loc3_.status == 2 ? 1 : 0;
         }
         return 0;
      }
      
      public function get overTime_1() : Number
      {
         var _loc1_:Number = Unify.createRecordTime;
         var _loc3_:Number = helpVo.growthBuffContinueTime * 86400000;
         return DateModelManager.getIns().changeTimeToDayEnd(_loc1_ + _loc3_);
      }
      
      public function get red_2() : int
      {
         var _loc8_:Array = null;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:NewPlayerTaskVo = null;
         var _loc6_:TaskDataVo = null;
         var _loc2_:Number = NewPlayerTaskProxy.getOverMinScoend();
         if(_loc2_ < GameData.serverTime)
         {
            return 2;
         }
         var _loc1_:Object = NewPlayerTaskProxy.datas;
         for(var _loc4_:int in _loc1_)
         {
            _loc8_ = _loc1_[_loc4_];
            _loc3_ = int(_loc8_.length);
            _loc5_ = 0;
            while(_loc5_ < _loc3_)
            {
               _loc7_ = _loc8_[_loc5_];
               _loc6_ = TaskManager.getIns().getGrowthCollectTask(_loc7_.id);
               if(_loc6_ && _loc6_.status == 2)
               {
                  return 1;
               }
               _loc5_++;
            }
         }
         return 0;
      }
      
      public function get red_3() : int
      {
         var _loc1_:Number = gcTaskOverTime;
         if(_loc1_ == 0)
         {
            _loc1_ = GameData.serverTime + 86400000;
         }
         _loc1_ += helpVo.growthChallengeHide;
         if(_loc1_ < GameData.serverTime)
         {
            return 2;
         }
         if(red_3_1 == 1)
         {
            return 1;
         }
         if(red_3_2 == 1)
         {
            return 1;
         }
         return 0;
      }
      
      public function get red_3_1() : int
      {
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         var _loc4_:Boolean = false;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = false;
         var _loc3_:Array = Unify.vos("GrowthChallengeReward");
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc6_];
            _loc4_ = GrowthManager.getIns().getHasReward(_loc5_.id);
            _loc1_ = GrowthManager.getIns().getHasMoreWelfare(_loc5_.levelType);
            _loc2_ = GrowthManager.getIns().currLevel >= _loc5_.level;
            if(!_loc4_)
            {
               if(_loc1_ && _loc2_)
               {
                  return 1;
               }
            }
            _loc6_++;
         }
         return 0;
      }
      
      public function get red_3_2() : int
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc1_:TaskDataVo = null;
         var _loc2_:Array = Unify.vos("GrowthChallengeTask");
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.tabLabel == 1)
            {
               _loc1_ = TaskManager.getIns().getGrowthCollectTask(_loc3_.id);
               if(_loc1_ && _loc1_.status == 2)
               {
                  return 1;
               }
            }
            _loc4_++;
         }
         return 0;
      }
      
      public function get red_4() : int
      {
         var _loc7_:int = 0;
         var _loc2_:DailyTaskVo = null;
         var _loc1_:TaskDataVo = null;
         var _loc6_:Object = null;
         var _loc3_:Number = DailyTaskManager.getIns().overTime;
         if(_loc3_ < GameData.serverTime)
         {
            return 2;
         }
         var _loc4_:Array = ItemVoManager.getIns().getConfigVosByKey("DailyTask");
         Unify.arraySortByParam(_loc4_,"id");
         var _loc5_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc7_];
            if(_loc2_.id == 970001)
            {
               if(DailyTaskManager.getIns().canSigin)
               {
                  return 1;
               }
            }
            else
            {
               _loc1_ = TaskManager.getIns().getDailyData(_loc2_.id);
               if(_loc1_ && _loc1_.id == DailyTaskManager.getIns().helpVo.type1)
               {
                  if(_loc1_.status == 2)
                  {
                     return 1;
                  }
               }
            }
            _loc7_++;
         }
         _loc4_ = ItemVoManager.getIns().getConfigVosByKey("DailyTaskReward");
         Unify.arraySortByParam(_loc4_,"id");
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc7_];
            if(!DailyTaskManager.getIns().reward[_loc6_.id])
            {
               if(DailyTaskManager.getIns().exp >= _loc6_.id)
               {
                  return 1;
               }
            }
            _loc7_++;
         }
         return 0;
      }
   }
}

