package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.TaskDataVo;
   import localfix.LocalHolidayUI;
   import models.vo.module.ActivityVo;
   import models.vo.module.HolidayWelfareHelperVo;
   import models.vo.module.HolidayWelfareTaskVo;
   import models.vo.module.HolidayWelfareVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   
   public class HWManager extends Singleton
   {
      
      private var data:Object;
      
      private var holidayMoney:int = 0;
      
      private var rewardHistory:Object;
      
      private var myLevel:int = 0;
      
      private var open:Object;
      
      public var helpVo:HolidayWelfareHelperVo;
      
      public function HWManager()
      {
         super();
      }
      
      public static function getIns() : HWManager
      {
         return Singleton.getIns(HWManager);
      }
      
      public function initData(param1:Object) : void
      {
         param1 = LocalHolidayUI.normalize(param1);
         helpVo = Unify.vo(1,"HolidayWelfareHelper") as HolidayWelfareHelperVo;
         if(param1.hasOwnProperty("holidayWelfare"))
         {
            data = param1.holidayWelfare;
            holidayMoney = data.holidayMoney || 0;
            rewardHistory = data.rewardHistory || {};
            open = data.open || {1:1};
            updateLevel();
         }
      }
      
      public function addMoney(param1:int) : void
      {
         holidayMoney += param1;
         updateLevel();
      }
      
      protected function updateLevel() : void
      {
         myLevel = Math.floor(holidayMoney / helpVo.oneHolidayMoney);
         myLevel += 1;
         if(myLevel >= helpVo.levelMax)
         {
            myLevel = helpVo.levelMax;
         }
      }
      
      public function money() : int
      {
         return holidayMoney;
      }
      
      public function get currLevel() : int
      {
         return myLevel;
      }
      
      public function getLevelExp() : Object
      {
         var _loc1_:int = holidayMoney % helpVo.oneHolidayMoney;
         var _loc3_:String = _loc1_ + "/" + helpVo.oneHolidayMoney;
         var _loc2_:Number = _loc1_ / helpVo.oneHolidayMoney;
         if(myLevel == helpVo.levelMax)
         {
            _loc3_ = "满级";
            _loc2_ = 1;
         }
         return {
            "level":myLevel,
            "show":_loc3_,
            "value":_loc2_
         };
      }
      
      public function getBgState(param1:int) : int
      {
         return myLevel >= param1 ? 1 : 2;
      }
      
      public function getHasReward(param1:int) : Boolean
      {
         return rewardHistory.hasOwnProperty(param1);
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
                  _loc2_ = rewardHistory.hasOwnProperty(_loc1_);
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
         var _loc1_:int = Unify.objLength(rewardHistory || {});
         var _loc3_:int = int(_loc2_.length);
         if(!getHasMoreWelfare(2))
         {
            _loc3_ *= 0.5;
         }
         return _loc3_ == _loc1_;
      }
      
      public function getHasMoreWelfare(param1:int) : Boolean
      {
         return open && open.hasOwnProperty(param1);
      }
      
      public function getHolidayWelfareTaskVo(param1:int) : HolidayWelfareTaskVo
      {
         if(LocalHolidayUI.isLocal())
         {
            return HolidayWelfareTaskVo(LocalHolidayUI.resolve(param1));
         }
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
      
      public function get openNum() : int
      {
         if(LocalHolidayUI.isLocal())
         {
            return LocalHolidayUI.tabs();
         }
         var _loc4_:int = 0;
         var _loc3_:ActivityVo = null;
         var _loc1_:int = 0;
         var _loc2_:Array = helpVo.activityTimeId;
         Unify.arraySortByParam(_loc2_,"id");
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = ItemVoManager.getIns().getConfigVoById(_loc2_[_loc4_],"Activity") as ActivityVo;
            if(_loc3_.openTime)
            {
               _loc1_++;
            }
            _loc4_++;
         }
         return _loc1_;
      }
      
      public function get prevChangeId() : Number
      {
         return helpVo.prevChangeId;
      }
      
      public function get changeId() : Number
      {
         return helpVo.changeId;
      }
      
      public function get changeId_1() : Number
      {
         return helpVo.changeId_1;
      }
      
      public function get closeTime() : Number
      {
         var _loc1_:Date = new Date(helpVo.isShowActivity);
         return _loc1_.time;
      }
   }
}

