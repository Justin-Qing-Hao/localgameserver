package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.LoverVo;
   import modules.utils.Unify;
   
   public class LoverDayManager extends Singleton
   {
      
      private var help:LoverVo;
      
      private var data:Object = {};
      
      public var codes:Array;
      
      public function LoverDayManager()
      {
         super();
      }
      
      public static function getIns() : LoverDayManager
      {
         return Singleton.getIns(LoverDayManager);
      }
      
      public function get helpVo() : LoverVo
      {
         return help;
      }
      
      public function initData(param1:Object) : void
      {
         help = Unify.vo(CommonConfig.loverId,"Lover") as LoverVo;
         if(param1.valentineDay)
         {
            data = param1.valentineDay;
            codes = data.codes;
         }
      }
      
      public function get isNewPlayer() : Boolean
      {
         var _loc1_:Number = Unify.createTime;
         return _loc1_ > help.accountTime;
      }
      
      public function get changeCodeNum() : int
      {
         var _loc1_:int = int(data.usedCdKeyCnt || 0);
         return help.loveCodeExchangeNum - _loc1_;
      }
      
      public function get getCodeNum() : int
      {
         var _loc6_:int = 0;
         var _loc5_:Array = null;
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:Array = help.loveCodeNum.split(";");
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc5_ = String(_loc4_[_loc6_]).split(",");
            _loc1_ = int(_loc5_[0]);
            _loc3_ = int(_loc5_[1]);
            if(ItemVoManager.getIns().isPassLevel(_loc1_))
            {
               _loc2_ += _loc3_;
            }
            _loc6_++;
         }
         return _loc2_;
      }
      
      public function get isGetLandReward() : Boolean
      {
         var _loc1_:Number = Number(data.landingRewardTime || 0);
         return _loc1_ > 0;
      }
      
      public function get hasTime() : Boolean
      {
         var _loc1_:LoverVo = Unify.vo(CommonConfig.loverId,"Lover");
         var _loc2_:ActivityVo = Unify.vo(_loc1_.activityId,"Activity") as ActivityVo;
         return DateModelManager.getIns().isTimeWithinByObj(_loc2_);
      }
      
      public function get redPoint() : Boolean
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(EveryDaySetting.getIns().valentineDayDailyRewardTime == 0)
         {
            return true;
         }
         if(EveryDaySetting.getIns().valentineDayCodeTime == 0)
         {
            _loc1_ = LoverDayManager.getIns().helpVo.activePoint;
            _loc2_ = EveryDaySetting.getIns().activePoint;
            return _loc2_ >= _loc1_;
         }
         return false;
      }
   }
}

