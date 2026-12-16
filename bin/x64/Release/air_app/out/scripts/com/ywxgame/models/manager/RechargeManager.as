package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.vo.module.ConsumerGiftVo;
   import models.vo.module.RechargeActivityVo;
   import modules.utils.Unify;
   
   public class RechargeManager extends Singleton
   {
      
      private var rechargeActivity:Object = {};
      
      private var tehui:Object = {};
      
      private var baoquan:Object = {};
      
      private var rechargeLandingReward:Object = {};
      
      private var value:Object = {};
      
      private var activityConsumeTicket:Object = {};
      
      private var activityRechargeTicket:Object = {};
      
      private var consumeGiftInfo:Object = {};
      
      private var rechargeDrawDay:Object = {};
      
      private var actRechargePoint:Object = {};
      
      public function RechargeManager()
      {
         super();
      }
      
      public static function getIns() : RechargeManager
      {
         return Singleton.getIns(RechargeManager);
      }
      
      public function initData(param1:Object) : void
      {
         this.value = param1;
         setData("rechargeActivity");
         setData("tehui");
         setData("baoquan");
         setData("rechargeLandingReward");
         setData("activityConsumeTicket");
         setData("activityRechargeTicket");
         setData("consumeGiftInfo");
         setData("rechargeDrawDay");
         setData("actRechargePoint");
      }
      
      public function setTehui(param1:*) : void
      {
         tehui = param1;
      }
      
      public function initBaoquan(param1:Object) : void
      {
         if(param1 is Number || param1 is int || param1 is uint)
         {
            baoquan = {"cnt":Number(param1)};
         }
         else
         {
            baoquan = param1 || {};
            if(!baoquan.hasOwnProperty("cnt") || baoquan.cnt == null)
            {
               baoquan.cnt = 0;
            }
         }
      }
      
      protected function setData(param1:String) : void
      {
         if(value.hasOwnProperty(param1))
         {
            if(param1 == "baoquan")
            {
               initBaoquan(value[param1]);
            }
            else
            {
               this[param1] = value[param1];
            }
         }
      }
      
      public function updateRecAct(param1:Object) : void
      {
         for(var _loc2_:String in param1)
         {
            push(param1[_loc2_]);
         }
      }
      
      public function push(param1:Object) : void
      {
         rechargeActivity[param1.id] = param1;
      }
      
      public function update(param1:Object) : void
      {
         rechargeActivity[param1.id].status = param1.status;
      }
      
      public function complete(param1:Object) : void
      {
         for(var _loc2_:String in rechargeActivity)
         {
            if(_loc2_ == param1)
            {
               rechargeActivity[_loc2_].status = 2;
            }
         }
      }
      
      public function getDataById(param1:*) : Object
      {
         var _loc3_:Object = null;
         for(var _loc2_:String in rechargeActivity)
         {
            if(_loc2_ == param1)
            {
               return rechargeActivity[_loc2_];
            }
            _loc3_ = rechargeActivity[_loc2_];
            if(_loc3_.activityId == param1)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public function getTicketById(param1:*) : Number
      {
         for(var _loc2_:String in rechargeActivity)
         {
            if(_loc2_ == param1)
            {
               return rechargeActivity[_loc2_].ticket;
            }
         }
         return 0;
      }
      
      public function getRechargeById(param1:*) : Object
      {
         var _loc6_:Object = null;
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:Array = [];
         for(var _loc4_:String in rechargeActivity)
         {
            _loc6_ = rechargeActivity[_loc4_];
            if(_loc6_.activityId == param1)
            {
               _loc7_.push(_loc6_);
            }
         }
         var _loc2_:int = int(Unify.vo(param1,"RechargeActivity").receiveNum);
         var _loc5_:int = 0;
         if(_loc7_.length > 0)
         {
            if(_loc2_ > 0)
            {
               _loc8_ = 0;
               while(_loc8_ < _loc7_.length)
               {
                  _loc6_ = _loc7_[_loc8_];
                  if(_loc6_.status == 2)
                  {
                     _loc5_++;
                  }
                  _loc8_++;
               }
               _loc3_ = _loc2_ <= _loc5_ ? 2 : 1;
               return {"status":_loc3_};
            }
            _loc8_ = 0;
            while(_loc8_ < _loc7_.length)
            {
               _loc6_ = _loc7_[_loc8_];
               if(_loc6_.status == 1)
               {
                  _loc5_++;
               }
               _loc8_++;
            }
            _loc3_ = _loc7_.length == _loc5_ ? 2 : 1;
            return {"status":_loc3_};
         }
         return null;
      }
      
      public function getDataByActivityId(param1:int) : Array
      {
         var _loc4_:Object = null;
         var _loc2_:Array = [];
         for(var _loc3_:String in rechargeActivity)
         {
            _loc4_ = rechargeActivity[_loc3_];
            if(_loc4_.activityId == param1)
            {
               _loc2_.push(_loc4_);
            }
         }
         return _loc2_;
      }
      
      public function getData() : Object
      {
         return rechargeActivity;
      }
      
      public function get isRechargeGiveGem() : int
      {
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         var _loc7_:RechargeActivityVo = Unify.vo(CommonConfig.dayRecharge,"RechargeActivity");
         var _loc2_:Array = RechargeManager.getIns().getDataByActivityId(CommonConfig.dayRecharge);
         var _loc1_:int = _loc7_.receiveNum;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc5_];
            if(_loc3_.status == 1)
            {
               _loc4_++;
            }
            else if(_loc3_.status == 2)
            {
               _loc6_++;
            }
            _loc5_++;
         }
         if(_loc6_ == _loc1_)
         {
            return -1;
         }
         return _loc4_;
      }
      
      public function updateTehui(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         trace(param1);
         _loc3_ = 0;
         while(_loc3_ < param1.consume.length)
         {
            _loc2_ = param1.consume[_loc3_];
            if(_loc2_.subType == "tehuiPoint")
            {
               tehui.tehuiPoint -= _loc2_.count;
            }
            else if(_loc2_.subType == "haohuaPoint")
            {
               tehui.haohuaPoint -= _loc2_.count;
            }
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < param1.give.length)
         {
            _loc2_ = param1.give[_loc3_];
            if(_loc2_.subType == "haohuaPoint")
            {
               tehui.haohuaPoint += _loc2_.count;
            }
            _loc3_++;
         }
      }
      
      public function get tehuiPoint() : int
      {
         return tehui.tehuiPoint;
      }
      
      public function get haohuaPoint() : int
      {
         return tehui.haohuaPoint;
      }
      
      public function get rechargeTicket() : int
      {
         var _loc1_:int = int(baoquan.rechargeTicket || 0);
         return Math.floor(_loc1_ / CommonConfig.rechargeBaoQuan);
      }
      
      public function get consumeTicket() : int
      {
         return baoquan.consumeTicket || 0;
      }
      
      public function get exchangeTicket() : int
      {
         var _loc1_:int = int(baoquan.exchangeTicket || 0);
         return Math.floor(_loc1_ / CommonConfig.rechargeBaoQuan);
      }
      
      public function get baoquanCnt() : int
      {
         return baoquan.cnt || 0;
      }
      
      public function updateBaoQuan(param1:int) : void
      {
         baoquan.cnt += param1;
      }
      
      public function get landingReward() : Object
      {
         return rechargeLandingReward;
      }
      
      public function get totayCanGetLadingReward() : Boolean
      {
         var _loc6_:Array = Unify.vos("RechargeLandingRewardUser");
         var _loc5_:int = int(landingReward.day || 0);
         var _loc3_:Number = Number(landingReward.lastGetTime || 0);
         var _loc2_:Number = GameData.serverTime;
         var _loc4_:String = DateModelManager.getIns().getFullDateTime(_loc3_);
         var _loc1_:String = DateModelManager.getIns().getFullDateTime(_loc2_);
         if(_loc5_ == _loc6_.length)
         {
            return false;
         }
         return _loc4_ != _loc1_;
      }
      
      public function get canGetRechargeReward() : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:RechargeActivityVo = null;
         var _loc2_:Object = null;
         var _loc1_:Array = CommonConfig.totalRecharge1.split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc3_ = Unify.vo(_loc1_[_loc4_],"RechargeActivity");
            if(_loc3_)
            {
               if(_loc3_.type > 100)
               {
                  if(ActivityManager.getIns().getRewardNum(_loc3_.type) == -1)
                  {
                     return true;
                  }
               }
               else
               {
                  _loc2_ = RechargeManager.getIns().getDataById(_loc3_.id);
                  if(_loc2_ && _loc2_.status == 1)
                  {
                     return true;
                  }
               }
            }
            _loc4_++;
         }
         return false;
      }
      
      public function get canGetEveryDay() : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:Array = CommonConfig.singleRechargeDay.split(";");
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = RechargeManager.getIns().getDataById(_loc1_[_loc3_]);
            if(_loc2_ && _loc2_.status == 1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function get getAllEveryDay() : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:Array = CommonConfig.singleRechargeDay.split(";");
         var _loc1_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = RechargeManager.getIns().getDataById(_loc2_[_loc4_]);
            if(_loc3_ && _loc3_.status == 2)
            {
               _loc1_++;
            }
            _loc4_++;
         }
         return _loc1_ == _loc2_.length;
      }
      
      public function get canRewardSuper() : Boolean
      {
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:Array = CommonConfig.showTotalRecharge.split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc1_ = int(_loc2_[_loc4_]);
            _loc3_ = RechargeManager.getIns().getDataById(_loc1_);
            if(_loc3_)
            {
               if(_loc3_.status == 1)
               {
                  return true;
               }
            }
            _loc4_++;
         }
         return false;
      }
      
      public function canRewardConsume(param1:int) : Boolean
      {
         var _loc9_:int = 0;
         var _loc8_:ConsumerGiftVo = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:Array = Unify.vos("ConsumerGift");
         _loc9_ = 0;
         while(_loc9_ < _loc6_.length)
         {
            _loc8_ = _loc6_[_loc9_];
            if(_loc8_.showType == param1)
            {
               _loc4_ = RechargeManager.getIns().getConsumeTicket(_loc8_.activityId);
               _loc2_ = _loc8_.consumeTicket;
               _loc7_ = Math.floor(_loc4_ / _loc2_);
               _loc5_ = RechargeManager.getIns().getConsumeGiftInfo(_loc8_.id);
               _loc3_ = _loc7_ - _loc5_;
               if(_loc3_ > 0)
               {
                  return true;
               }
            }
            _loc9_++;
         }
         return false;
      }
      
      public function get superParam() : Object
      {
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:Array = CommonConfig.showTotalRecharge.split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc1_ = int(_loc2_[_loc4_]);
            _loc3_ = RechargeManager.getIns().getDataById(_loc1_);
            if(_loc3_)
            {
               if(_loc3_.status == 1)
               {
                  return {"activeId":_loc1_};
               }
            }
            _loc4_++;
         }
         return null;
      }
      
      public function getConsumeGiftInfo(param1:int) : Number
      {
         var _loc2_:Object = consumeGiftInfo[param1];
         if(_loc2_)
         {
            return _loc2_.cnt;
         }
         return 0;
      }
      
      public function getConsumeTicket(param1:int) : Number
      {
         return activityConsumeTicket[param1];
      }
      
      public function getRechargeTicket(param1:int) : Number
      {
         return activityRechargeTicket[param1] || 0;
      }
      
      public function get midAtuRed() : Boolean
      {
         return Math.floor(Unify.rechargeMoney / 1000) > 0;
      }
      
      public function set rechargeDrawData(param1:Object) : void
      {
         rechargeDrawDay = param1;
      }
      
      public function get rechargeDrawData() : Object
      {
         return rechargeDrawDay;
      }
      
      public function getRechargeDraw(param1:int) : Boolean
      {
         if(rechargeDrawDay && rechargeDrawDay.draw)
         {
            return rechargeDrawDay.draw.hasOwnProperty(param1);
         }
         return false;
      }
      
      public function get rechargeDrawRed() : int
      {
         var _loc7_:int = 0;
         var _loc5_:Object = null;
         var _loc3_:Object = Unify.vo(1,"RechargeDraw");
         var _loc1_:Object = Unify.vo(_loc3_.rechargeActivityId,"RechargeActivity");
         var _loc4_:Array = RechargeManager.getIns().getDataByActivityId(_loc3_.rechargeActivityId);
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = int(_loc1_.receiveNum);
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            _loc5_ = _loc4_[_loc7_];
            if(_loc5_.status == 1)
            {
               _loc6_++;
            }
            else if(_loc5_.status == 2)
            {
               _loc8_++;
            }
            _loc7_++;
         }
         if(_loc8_ >= _loc2_)
         {
            return -1;
         }
         if(_loc6_ > 0)
         {
            return 1;
         }
         return 0;
      }
      
      public function getActRechargePoint() : Object
      {
         return actRechargePoint;
      }
      
      public function get yuanbao2() : Number
      {
         var _loc3_:Object = null;
         var _loc8_:int = 0;
         var _loc2_:Array = null;
         var _loc7_:String = null;
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc9_:Array = CommonConfig.jubaopenExchangeRate.split(";");
         var _loc6_:Array = _loc9_[0].split(",");
         var _loc5_:Array = _loc9_[1].split(",");
         _loc9_ = [_loc6_,_loc5_];
         if(actRechargePoint && actRechargePoint.hadGet)
         {
            _loc3_ = actRechargePoint.hadGet;
            _loc8_ = 0;
            while(_loc8_ < _loc9_.length)
            {
               _loc2_ = _loc9_[_loc8_];
               _loc7_ = _loc2_[0];
               _loc1_ = int(_loc2_[1]);
               if(_loc3_[_loc7_])
               {
                  _loc4_ += _loc3_[_loc7_] * _loc1_;
               }
               _loc8_++;
            }
         }
         return _loc4_;
      }
      
      public function get canGetYuanbao2() : Number
      {
         var _loc3_:Object = null;
         var _loc11_:int = 0;
         var _loc2_:Array = null;
         var _loc10_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:int = int(actRechargePoint.point || 0);
         var _loc12_:Array = CommonConfig.jubaopenExchangeRate.split(";");
         var _loc8_:Array = _loc12_[0].split(",");
         var _loc6_:Array = _loc12_[1].split(",");
         _loc12_ = [_loc8_,_loc6_];
         if(actRechargePoint && actRechargePoint.hadGet)
         {
            _loc3_ = actRechargePoint.hadGet;
            _loc11_ = 0;
            while(_loc11_ < _loc12_.length)
            {
               _loc2_ = _loc12_[_loc11_];
               _loc10_ = int(_loc2_[0]);
               _loc5_ = int(_loc2_[1]);
               _loc7_ = int(_loc3_[_loc10_]);
               _loc9_ = Math.floor((_loc1_ - _loc10_ * _loc7_) / _loc10_);
               if(_loc9_ > 0)
               {
                  _loc4_ += _loc5_ * _loc9_;
               }
               _loc11_++;
            }
         }
         return _loc4_;
      }
      
      public function getLastDay() : Object
      {
         var _loc1_:Number = Number(CommonConfig.showTotalRecharge.split(";")[0]);
         var _loc3_:String = Unify.vo(_loc1_,"RechargeActivity").showUnderTime;
         var _loc2_:Number = DateModelManager.getIns().getTimeNumber(_loc3_);
         if(_loc2_ < 86400)
         {
            return {"time":_loc2_};
         }
         return {"time":0};
      }
   }
}

