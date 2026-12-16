package models.managers
{
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Singleton;
   import flash.events.Event;
   import flash.utils.clearTimeout;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.proxys.RequestProxy;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.OpenTimeVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.time.TimeAbstract;
   import modules.utils.time.TimeFactory;
   
   public class DateModelManager extends Singleton
   {
      
      public static const TIME_ONLINE:String = "onlineTime";
      
      public static const NUM_YEAR:Number = 31536000000;
      
      private var proxy:RequestProxy;
      
      private var time:Number = -1;
      
      private var onlineStart:Number = 0;
      
      private var onlineCurr:Number = 0;
      
      private var locadSyncTime:Number = 0;
      
      private var serverSyncTime:Number = 0;
      
      private var timeFuns:Object = {};
      
      public function DateModelManager()
      {
         super();
      }
      
      public static function getIns() : DateModelManager
      {
         return Singleton.getIns(DateModelManager);
      }
      
      public function initServerSyncTime(param1:Number) : void
      {
         this.serverSyncTime = param1;
      }
      
      public function get oneDayMillisecond() : Number
      {
         return 86400000;
      }
      
      public function setTimeoutRequest() : void
      {
         if(time > 0)
         {
            clearTimeout(time);
         }
         time = setTimeout(this.setTimeoutRequest,300000);
         this.requestTime();
      }
      
      public function requestTime(param1:Function = null) : void
      {
         var backFun:Function = param1;
         if(proxy == null)
         {
            proxy = new RequestProxy("DateModelManager");
            ApplicationFacade.getInstance().registerProxy(proxy);
         }
         proxy.sendMessage("scene.userHandler.getCurDateTime",(function():*
         {
            var backFunction:Function;
            return backFunction = function(param1:*):void
            {
               locadSyncTime = getTimer();
               serverSyncTime = param1.serverTime;
               GameData.serverTime = serverSyncTime;
               ApplicationFacade.getInstance().sendNotification("UPDATE_SERVER_TIME");
               if(backFun != null)
               {
                  backFun(GameData.serverTime);
               }
            };
         })());
         sendClickCount();
      }
      
      public function sendClickCount() : void
      {
         if(Unify.objLength(GameData.countOpenModuleData) > 0)
         {
            proxy.sendMessage("scene.userHandler.clientClick",function():void
            {
               GameData.countOpenModuleData = {};
            },{"data":GameData.countOpenModuleData});
         }
      }
      
      public function getDateByTime(param1:Number) : Date
      {
         var _loc2_:Date = new Date();
         _loc2_.time = param1;
         return _loc2_;
      }
      
      public function changeTimeToDayEnd(param1:Number) : Number
      {
         var _loc2_:Date = getDateByTime(param1);
         _loc2_.hours = 23;
         _loc2_.minutes = 59;
         _loc2_.seconds = 59;
         return _loc2_.time;
      }
      
      public function getFullDatetime(param1:Number, param2:String = "/") : String
      {
         var _loc3_:Date = getDateByTime(param1);
         return _loc3_.fullYear + param2 + (int(_loc3_.month + 1)) + param2 + _loc3_.date + " " + numberFormat(_loc3_.hours) + ":" + numberFormat(_loc3_.minutes) + ":" + numberFormat(_loc3_.seconds);
      }
      
      public function getFullDatetimeOther(param1:Number, param2:Boolean = false, param3:String = "/") : String
      {
         var _loc5_:Date = getDateByTime(param1);
         var _loc4_:String = _loc5_.fullYear + param3 + (int(_loc5_.month + 1)) + param3 + _loc5_.date;
         if(param2 == false)
         {
            _loc4_ += "-" + numberFormat(_loc5_.hours) + ":" + numberFormat(_loc5_.minutes) + ":" + numberFormat(_loc5_.seconds);
         }
         return _loc4_;
      }
      
      public function getFullDateTimeHz(param1:Number) : String
      {
         var _loc2_:Date = getDateByTime(param1);
         return _loc2_.fullYear + "年" + (int(_loc2_.month + 1)) + "月" + _loc2_.date + "日 " + numberFormat(_loc2_.hours) + ":" + numberFormat(_loc2_.minutes) + "";
      }
      
      public function getFullDateTime(param1:Number) : String
      {
         var _loc2_:Date = getDateByTime(param1);
         return _loc2_.fullYear + "年" + (int(_loc2_.month + 1)) + "月" + _loc2_.date + "日 ";
      }
      
      public function getFullDate(param1:String = "/") : String
      {
         var _loc2_:Date = getServeDate();
         return _loc2_.fullYear + param1 + (int(_loc2_.month + 1)) + param1 + _loc2_.date;
      }
      
      public function getServeDate() : Date
      {
         return getDateByTime(GameData.serverTime);
      }
      
      public function getLocalDate() : Date
      {
         return new Date();
      }
      
      public function getLocalFullDatetime(param1:String = "-") : String
      {
         var _loc2_:Date = new Date();
         return _loc2_.fullYear + param1 + (int(_loc2_.month + 1)) + param1 + _loc2_.date + " " + _loc2_.hours + ":" + _loc2_.minutes + ":" + _loc2_.seconds;
      }
      
      public function getReTime(param1:*) : String
      {
         var _loc2_:Number = (param1 - GameData.serverTime) / 1000;
         if(_loc2_ > 0)
         {
            return getTimeFormatByNum(_loc2_);
         }
         return "00:00:00";
      }
      
      public function getTimeFormatByNum(param1:Number, param2:String = ":", param3:int = 3) : String
      {
         var _loc6_:* = null;
         var _loc7_:String = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         if(param3 == 1)
         {
            return numberFormat(param1);
         }
         if(param3 == 2)
         {
            _loc4_ = numberFormat(param1 / 60);
            _loc5_ = numberFormat(param1 % 60);
            return _loc4_ + param2 + _loc5_;
         }
         _loc7_ = numberFormat(param1 / 60 / 60 >> 0);
         _loc4_ = numberFormat(param1 / 60 % 60);
         _loc5_ = numberFormat(param1 % 60);
         return _loc7_ + param2 + _loc4_ + param2 + _loc5_;
      }
      
      public function getRemainTime(param1:Number) : Number
      {
         return (param1 - GameData.serverTime) / 1000;
      }
      
      public function getRemainTimeByStr(param1:String) : Number
      {
         var _loc2_:Date = new Date(param1);
         _loc2_.setHours(_loc2_.hoursUTC);
         return getRemainTime(_loc2_.getTime());
      }
      
      public function getRemainDayAndTime(param1:Number) : String
      {
         param1 = getRemainTime(param1);
         var _loc4_:Array = getRemainDayHoursMinute(param1);
         var _loc5_:int = int(_loc4_[0]);
         var _loc3_:int = int(_loc4_[1]);
         var _loc2_:int = int(_loc4_[2]);
         if(_loc5_ > 0)
         {
            return _loc5_ + "天" + _loc3_ + "小时";
         }
         if(_loc3_ > 0)
         {
            return _loc3_ + "小时" + _loc2_ + "分钟";
         }
         if(_loc2_ > 0)
         {
            return _loc2_ + "分钟";
         }
         return "过时";
      }
      
      public function getRemainMinuteSecond(param1:Number) : String
      {
         param1 = getRemainTime(param1);
         var _loc4_:Array = getRemainDayHoursMinute(param1);
         var _loc2_:int = int(_loc4_[2]);
         var _loc3_:int = int(_loc4_[3]);
         return _loc2_ + "分" + _loc3_ + "秒";
      }
      
      public function getRemainDayHoursMinute(param1:Number) : Array
      {
         var _loc6_:Number = 86400;
         var _loc5_:int = param1 / _loc6_;
         var _loc4_:int = (param1 - _loc5_ * _loc6_) / 3600;
         var _loc2_:int = (param1 - _loc5_ * _loc6_ - _loc4_ * 3600) / 60;
         var _loc3_:int = param1 - _loc5_ * _loc6_ - _loc4_ * 3600 - _loc2_ * 60;
         return [_loc5_,_loc4_,_loc2_,_loc3_];
      }
      
      public function getRemainDayAndTimeOther(param1:Number) : String
      {
         var _loc2_:String = getRemainDayAndTime(param1);
         var _loc3_:Array = _loc2_.split("天");
         if(_loc3_.length == 2)
         {
            _loc2_ = int(_loc3_[0]) + 1 + "天";
         }
         else
         {
            _loc2_ = "1天";
         }
         return _loc2_;
      }
      
      public function numberFormat(param1:int) : String
      {
         if(param1 >= 10)
         {
            return String(param1);
         }
         return "0" + param1;
      }
      
      public function formatNumber(param1:*) : String
      {
         if(Number(param1) < 10 && param1.length == 2)
         {
            return String(param1).substr(1,1);
         }
         return param1;
      }
      
      public function dateToMinSecond(param1:String) : Number
      {
         param1 = param1.replace(/\-/g,"/");
         var _loc2_:Date = new Date(param1);
         return _loc2_.time;
      }
      
      public function isTimeWithin(param1:String, param2:String, param3:Number = 0) : Boolean
      {
         param1 = param1.split("-")[0] + " " + param1.split("-")[1];
         param2 = param2.split("-")[0] + " " + param2.split("-")[1];
         var _loc5_:Date = new Date(param1);
         var _loc4_:Date = getServeDate();
         var _loc6_:Date = new Date(param2);
         if(param3 > 0)
         {
            _loc4_ = new Date(param3);
         }
         if(_loc4_.getTime() >= _loc5_.getTime() && _loc4_.getTime() <= _loc6_.getTime())
         {
            return true;
         }
         return false;
      }
      
      public function isTimeWithinByObj(param1:Object, param2:Number = 0) : Boolean
      {
         if(!param1.hasOwnProperty("shelfTime") || !param1.hasOwnProperty("underTime"))
         {
            throw new Error("缺少shelfTime或underTime");
         }
         return isTimeWithin(param1.shelfTime,param1.underTime,param2);
      }
      
      public function isTimeWithinByActivityId(param1:int) : Boolean
      {
         var _loc2_:ActivityVo = ItemVoManager.getIns().getConfigVoById(param1,"Activity") as ActivityVo;
         return isTimeWithin(_loc2_.showShelfTime,_loc2_.showUnderTime);
      }
      
      public function getTimeNumber(param1:*) : int
      {
         var _loc5_:Array = String(param1).split("-");
         if(_loc5_.length == 2)
         {
            param1 = _loc5_[0] + " " + _loc5_[1];
         }
         else if(_loc5_.length == 3)
         {
            param1 = _loc5_[0] + "/" + _loc5_[1] + "/" + _loc5_[2];
         }
         var _loc2_:Date = getServeDate();
         var _loc4_:Date = new Date(param1);
         return int((_loc4_.getTime() - _loc2_.getTime()) / 1000);
      }
      
      public function getRemainDay(param1:*) : Number
      {
         var _loc2_:Date = getServeDate();
         var _loc4_:Date = new Date(param1);
         var _loc3_:int = (_loc4_.getTime() - _loc2_.getTime()) / 1000;
         return _loc3_ > 0 ? int(_loc3_ / 86400) : -1;
      }
      
      public function getTimeString(param1:*) : String
      {
         var _loc2_:uint = uint(getTimeNumber(param1));
         return getTimeStringByNumber(_loc2_);
      }
      
      public function getTimeStringByNumber(param1:uint) : String
      {
         if(param1 <= 0)
         {
            return "-1";
         }
         var _loc4_:Array = getRemainDayHoursMinute(param1);
         var _loc5_:int = int(_loc4_[0]);
         var _loc3_:int = int(_loc4_[1]);
         var _loc2_:int = int(_loc4_[2]);
         if(_loc5_ > 0)
         {
            return _loc5_ + "天" + _loc3_ + "时";
         }
         if(_loc3_ > 0)
         {
            return _loc3_ + "小时" + _loc2_ + "分钟";
         }
         return _loc2_ + "分钟";
      }
      
      public function getTimeArray(param1:*) : Array
      {
         var _loc5_:int = getTimeNumber(param1);
         if(_loc5_ <= 0)
         {
            return [];
         }
         var _loc6_:int = _loc5_ / 86400;
         var _loc4_:int = (_loc5_ - _loc6_ * 24 * 60 * 60) / 3600;
         var _loc2_:int = (_loc5_ - _loc6_ * 24 * 60 * 60 - _loc4_ * 3600) / 60;
         var _loc3_:int = _loc5_ - _loc6_ * 24 * 60 * 60 - _loc4_ * 3600 - _loc2_ * 60;
         return [_loc4_,_loc2_,_loc3_];
      }
      
      public function getMonthDateNum(param1:Number) : Number
      {
         var _loc2_:Date = new Date(param1);
         return _loc2_.fullYear * 10000 + _loc2_.month * 100 + _loc2_.date;
      }
      
      public function getDateFormat(param1:String, param2:int = 0, param3:int = 2) : String
      {
         var _loc5_:String = null;
         var _loc7_:int = 0;
         var _loc6_:Array = param1.split("-")[0].split("/");
         _loc6_ = _loc6_.concat(param1.split("-")[1].split(":"));
         var _loc4_:Array = ["年","月","日","时","分","秒"];
         _loc5_ = "";
         _loc7_ = param2;
         while(_loc7_ <= param3)
         {
            _loc5_ += _loc6_[_loc7_] + _loc4_[_loc7_];
            _loc7_++;
         }
         return _loc5_;
      }
      
      public function get week() : Number
      {
         var _loc1_:Date = getServeDate();
         return _loc1_.day;
      }
      
      public function get weekChange() : Number
      {
         var _loc1_:int = week;
         return _loc1_ == 0 ? 7 : _loc1_;
      }
      
      public function getWeekName(param1:int) : String
      {
         var _loc2_:Array = ["周日","周一","周二","周三","周四","周五","周六"];
         if(param1 >= 0 && 0 < _loc2_.length)
         {
            return _loc2_[param1];
         }
         return "周八";
      }
      
      public function getYearMonthDate(param1:*) : String
      {
         var _loc4_:String = null;
         var _loc5_:Date = null;
         var _loc2_:String = "";
         var _loc3_:Array = [];
         if(param1 is String)
         {
            _loc4_ = String(param1).split("-")[0];
            _loc3_ = _loc4_.split("/");
         }
         else
         {
            _loc5_ = getDateByTime(Number(param1));
            _loc3_.push(_loc5_.fullYear,int(_loc5_.month + 1),_loc5_.date);
         }
         for each(var _loc6_ in _loc3_)
         {
            _loc2_ += numberFormat(int(_loc6_));
         }
         return _loc2_;
      }
      
      public function serverTimeGreaterThanTime(param1:String) : Boolean
      {
         var _loc6_:Array = param1.split("-");
         param1 = _loc6_[0] + " " + _loc6_[1];
         var _loc3_:Date = new Date(param1);
         var _loc2_:Date = getServeDate();
         var _loc4_:Number = _loc2_.getTime();
         var _loc5_:Number = _loc3_.getTime();
         return _loc4_ > _loc5_;
      }
      
      public function setTimeOnline() : void
      {
         var time:TimeAbstract;
         var onTime:* = function(param1:Event):void
         {
            onlineCurr = getTimer() - onlineStart;
            var _loc2_:Number = getTimer() - locadSyncTime;
            if(serverSyncTime > 0)
            {
               GameData.serverTime = serverSyncTime + _loc2_;
               for each(var _loc3_:Function in timeFuns)
               {
                  _loc3_();
               }
            }
         };
         var timeName:String = "onlineTime";
         onlineStart = getTimer();
         onlineCurr = 0;
         TimeFactory.getIns().removeTime(timeName);
         time = TimeFactory.getIns().createTime(timeName,"up") as TimeAbstract;
         time.addEventListener("change",onTime);
         time.setTimeStart(0);
      }
      
      public function get onlineTime() : Number
      {
         return onlineCurr;
      }
      
      public function getTimeNumByTimeStr(param1:String) : Number
      {
         var _loc4_:Array = param1.split("-");
         var _loc2_:String = _loc4_[0] + " " + _loc4_[1];
         var _loc3_:Date = new Date(_loc2_);
         return _loc3_.getTime();
      }
      
      public function getNighttime(param1:Number) : Number
      {
         var _loc2_:Date = new Date(param1);
         _loc2_.setHours(23,59,59,0);
         return _loc2_.getTime();
      }
      
      public function loginShow(param1:Number) : String
      {
         var _loc3_:String = null;
         var _loc2_:Number = (GameData.serverTime - param1) / 1000;
         var _loc4_:int = Math.round(_loc2_ / 86400);
         if(_loc4_ <= 0 || param1 <= 0)
         {
            _loc3_ = "今日已登陆";
         }
         else if(_loc4_ < 30)
         {
            _loc3_ = "离线" + _loc4_ + "天";
         }
         else if(_loc4_ < 365)
         {
            _loc3_ = "离线" + int(_loc4_ / 30) + "月";
         }
         else
         {
            _loc3_ = "离线" + int(_loc4_ / 365) + "年";
         }
         return _loc3_;
      }
      
      public function isOpenTime(param1:int) : Boolean
      {
         var _loc11_:int = 0;
         var _loc8_:String = null;
         var _loc7_:Array = null;
         var _loc4_:Array = null;
         var _loc3_:Array = null;
         var _loc2_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc12_:OpenTimeVo = Unify.vo(param1,"OpenTime");
         var _loc10_:Date = new Date();
         var _loc6_:Number = _loc10_.getTime();
         var _loc5_:Array = _loc12_.time.split(";");
         if(_loc12_.isOpen == 0)
         {
            return true;
         }
         _loc11_ = 0;
         while(_loc11_ < _loc5_.length)
         {
            _loc8_ = _loc5_[_loc11_];
            _loc7_ = _loc8_.split("-");
            _loc4_ = _loc7_[0].split(":");
            _loc3_ = _loc7_[1].split(":");
            _loc10_.setHours(_loc4_[0] || 0,_loc4_[1] || 0,_loc4_[2] || 0);
            _loc2_ = _loc10_.getTime();
            _loc10_.setHours(_loc3_[0] || 0,_loc3_[1] || 0,_loc3_[2] || 0);
            _loc9_ = _loc10_.getTime();
            if(_loc6_ > _loc2_ && _loc6_ < _loc9_)
            {
               return true;
            }
            _loc11_++;
         }
         CreateComponent.createAutoWarnBar("不在开放时间段内");
         return false;
      }
      
      public function getServerTimeMaxTime(param1:Number) : Boolean
      {
         var _loc2_:Number = GameData.serverTime;
         return _loc2_ > param1;
      }
      
      public function addTimeFun(param1:String, param2:Function) : void
      {
         timeFuns[param1] = param2;
      }
      
      public function removeTimeFun(param1:String) : void
      {
         delete timeFuns[param1];
      }
      
      public function getTimeFormt(param1:Object = null) : *
      {
         var _loc8_:Array = null;
         var _loc13_:String = null;
         var _loc9_:Boolean = param1.time || 10000;
         var _loc5_:Boolean = param1.dateType || "z";
         var _loc17_:Boolean = param1.dateNum || 3;
         var _loc7_:Boolean = param1.timeType || 1;
         var _loc3_:Boolean = param1.timeNum || 3;
         var _loc10_:Boolean = param1.weekType || 1;
         var _loc21_:Boolean = param1.returnArr || true;
         var _loc6_:Date = new Date(_loc9_);
         var _loc15_:Number = _loc6_.getFullYear();
         var _loc4_:String = numberFormat(_loc6_.getMonth() + 1);
         var _loc18_:String = numberFormat(_loc6_.getDate());
         var _loc16_:String = numberFormat(_loc6_.getHours());
         var _loc2_:String = numberFormat(_loc6_.getMinutes());
         var _loc12_:String = numberFormat(_loc6_.getSeconds());
         var _loc20_:Number = _loc6_.getDay();
         var _loc14_:String = "";
         var _loc19_:String = "";
         var _loc11_:String = "";
         if(_loc5_)
         {
            if(_loc5_ === "z")
            {
               _loc4_ = formatNumber(_loc4_);
               _loc18_ = formatNumber(_loc18_);
               _loc14_ = _loc15_ + "年" + _loc4_ + "月" + _loc18_ + "日";
               switch(_loc17_)
               {
                  case 2:
                     _loc14_ = _loc14_.split("月")[0] + "月";
                     break;
                  case -2:
                     _loc14_ = _loc14_.split("年")[1];
               }
            }
            else
            {
               _loc14_ = _loc15_ + _loc5_ + _loc4_ + _loc5_ + _loc18_;
               switch(_loc17_)
               {
                  case 2:
                     _loc14_ = _loc14_.split(_loc5_)[0] + _loc5_ + _loc14_.split(_loc5_)[1];
                     break;
                  case -2:
                     _loc14_ = _loc14_.split(_loc5_)[1] + _loc5_ + _loc14_.split(_loc5_)[2];
               }
            }
         }
         if(_loc7_)
         {
            switch(_loc7_)
            {
               case 1:
                  _loc19_ = _loc16_ + "时" + _loc2_ + "分" + _loc12_ + "秒";
                  switch(_loc3_)
                  {
                     case 2:
                        _loc19_ = _loc19_.split("分")[0] + "分";
                        break;
                     case -2:
                        _loc19_ = _loc19_.split("时")[1];
                  }
                  break;
               case 2:
                  _loc19_ = _loc16_ + ":" + _loc2_ + ":" + _loc12_;
                  switch(_loc3_)
                  {
                     case 2:
                        _loc19_ = _loc19_.split(":")[0] + ":" + _loc19_.split(":")[1];
                        break;
                     case -2:
                        _loc19_ = _loc19_.split(":")[1] + ":" + _loc19_.split(":")[2];
                  }
            }
         }
         if(_loc10_)
         {
            _loc8_ = ["日","一","二","三","四","五","六"];
            _loc13_ = _loc8_[_loc20_];
            if(_loc10_ === 1)
            {
               _loc11_ = "周" + _loc13_;
            }
            if(_loc10_ === 2)
            {
               _loc11_ = "星期" + _loc13_;
            }
         }
         if(_loc14_.substr(0,1) === "0")
         {
            _loc14_ = _loc14_.substr(1,_loc14_.length);
         }
         if(_loc19_.substr(0,1) === "0")
         {
            _loc19_ = _loc19_.substr(1,_loc19_.length);
         }
         if(_loc21_)
         {
            return [_loc14_,_loc19_,_loc11_];
         }
         return _loc14_ + " " + _loc19_ + " " + _loc11_;
      }
      
      public function isTodayTime(param1:Number) : Boolean
      {
         var _loc3_:String = null;
         var _loc2_:String = null;
         if(param1 > 0)
         {
            _loc3_ = getFullDateTime(param1);
            _loc2_ = getFullDateTime(GameData.time);
            return _loc3_ == _loc2_;
         }
         return false;
      }
      
      public function getYearNum(param1:Number, param2:String = "down") : int
      {
         var _loc3_:Number = (GameData.serverTime - param1) / 31536000000;
         return param2 == "down" ? Math.floor(_loc3_) : Math.ceil(_loc3_);
      }
      
      public function getCreateTime(param1:Number) : String
      {
         param1 = (GameData.serverTime - param1) / 1000;
         param1 = int(getRemainDayHoursMinute(param1)[0]) + 1;
         return param1 + "";
      }
      
      public function addDay(param1:Number, param2:int) : Number
      {
         return param1 + param2 * 86400000;
      }
   }
}

