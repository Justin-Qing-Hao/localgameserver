package localsignin
{
   import flash.utils.getDefinitionByName;
   
   public final class MonthBridge
   {
      
      private static var days:Object;
      
      private static var totals:Object;
      
      private static var helper:Object;
      
      private static var activity:Object;
      
      public function MonthBridge()
      {
         super();
      }
      
      private static function cls(param1:String) : Object
      {
         return getDefinitionByName(param1);
      }
      
      private static function clone(param1:Object) : Object
      {
         return JSON.parse(JSON.stringify(param1));
      }
      
      private static function two(param1:int) : String
      {
         return param1 < 10 ? "0" + param1 : String(param1);
      }
      
      private static function now() : Date
      {
         var _loc1_:Number = Number(cls("models.GameData").serverTime);
         if(!isFinite(_loc1_) || _loc1_ <= 0)
         {
            throw new Error("月签到尚未取得服务器时间");
         }
         return new Date(_loc1_ + 28800000);
      }
      
      public static function today() : String
      {
         var _loc1_:Date = now();
         return _loc1_.fullYearUTC + two(_loc1_.monthUTC + 1) + two(_loc1_.dateUTC);
      }
      
      public static function year(param1:Number) : Number
      {
         return Math.floor(param1 / 100);
      }
      
      public static function month(param1:Number) : Number
      {
         return param1 % 100;
      }
      
      public static function openMonth(param1:Number) : Boolean
      {
         var _loc4_:Date = null;
         _loc4_ = now();
         var _loc3_:Number = _loc4_.fullYearUTC * 100 + _loc4_.monthUTC + 1;
         var _loc2_:Date = new Date(Date.UTC(_loc4_.fullYearUTC,_loc4_.monthUTC - 1,1));
         return param1 == _loc3_ || param1 == _loc2_.fullYearUTC * 100 + _loc2_.monthUTC + 1 && _loc4_.dateUTC <= 7;
      }
      
      public static function canGetReward(param1:Object) : Boolean
      {
         var _loc3_:int = 0;
         var _loc13_:Date = null;
         var _loc11_:String = null;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc14_:String = null;
         if(param1 == null)
         {
            return false;
         }
         var _loc2_:Date = now();
         var _loc12_:String = today();
         var _loc9_:String = _loc12_.substr(0,6);
         if(param1[_loc9_] == null || param1[_loc9_].days == null || !param1[_loc9_].days[_loc12_])
         {
            return true;
         }
         _loc3_ = -1;
         while(_loc3_ <= 0)
         {
            _loc13_ = new Date(Date.UTC(_loc2_.fullYearUTC,_loc2_.monthUTC + _loc3_,1));
            _loc11_ = String(_loc13_.fullYearUTC) + two(_loc13_.monthUTC + 1);
            if(!(!openMonth(Number(_loc11_)) || param1[_loc11_] == null))
            {
               _loc4_ = new Date(Date.UTC(_loc13_.fullYearUTC,_loc13_.monthUTC + 1,0)).dateUTC;
               _loc6_ = 0;
               var _loc10_:Object = param1[_loc11_].days;
               var _loc5_:Object = param1[_loc11_].totalReward;
               _loc8_ = 1;
               while(_loc8_ <= _loc4_)
               {
                  _loc14_ = _loc11_ + two(_loc8_);
                  if((Number(_loc14_)) <= Number(_loc12_) && _loc10_ != null && (_loc10_[_loc14_] === true || _loc10_[_loc14_] === 1))
                  {
                     _loc6_++;
                  }
                  _loc8_++;
               }
               for each(var _loc7_:int in [3,10,18,Math.min(30,_loc4_)])
               {
                  if(_loc6_ >= _loc7_ && (_loc5_ == null || !_loc5_.hasOwnProperty(_loc11_ + "_" + _loc7_)))
                  {
                     return true;
                  }
               }
            }
            _loc3_++;
         }
         return false;
      }
      
      private static function stamp(param1:int, param2:int, param3:int, param4:Boolean = false) : String
      {
         return param1 + "/" + two(param2) + "/" + two(param3) + (param4 ? "-23:59:59" : "-00:00:00");
      }
      
      private static function put(param1:Object, param2:String, param3:String, param4:Object) : void
      {
         param1.getConfigData(param2);
         param1.setConfigData(param2,param3,param4);
         var _loc5_:Object = param1.getConfigVoById(param3,param2);
         if(_loc5_ != null)
         {
            _loc5_.buildFromObject(param4);
         }
      }
      
      public static function prepare(param1:Object) : Object
      {
         var _loc8_:int = 0;
         var _loc9_:* = null;
         var _loc15_:Object = null;
         var _loc10_:Object = null;
         var _loc6_:int = 0;
         var _loc17_:Date = null;
         var _loc14_:int = 0;
         var _loc16_:String = null;
         var _loc2_:Date = null;
         var _loc13_:Array = null;
         var _loc12_:int = 0;
         var _loc4_:Object = cls("models.vo.module.ItemVoManager").getIns();
         var _loc5_:Date = now();
         if(days == null)
         {
            days = {};
            totals = {};
            _loc10_ = _loc4_.getConfigData("SigninMonth");
            _loc8_ = 1;
            while(_loc8_ <= 31)
            {
               days[String(_loc8_)] = clone(_loc10_["202608" + two(_loc8_)]);
               _loc8_++;
            }
            _loc10_ = _loc4_.getConfigData("SigninMonthTotal");
            for each(_loc8_ in [3,10,18,30])
            {
               totals[String(_loc8_)] = clone(_loc10_["202608_" + _loc8_]);
            }
            helper = clone(_loc4_.getConfigData("SigninMonthHelper")["202608"]);
            activity = clone(_loc4_.getConfigData("Activity")["202608"]);
         }
         if(param1 == null)
         {
            param1 = {};
         }
         var _loc3_:Array = [];
         _loc6_ = -1;
         while(_loc6_ <= 0)
         {
            _loc17_ = new Date(Date.UTC(_loc5_.fullYearUTC,_loc5_.monthUTC + _loc6_,1));
            _loc14_ = _loc17_.fullYearUTC;
            var _loc11_:int = _loc17_.monthUTC + 1;
            _loc16_ = String(_loc14_) + two(_loc11_);
            var _loc7_:int = new Date(Date.UTC(_loc14_,_loc11_,0)).dateUTC;
            _loc2_ = new Date(Date.UTC(_loc14_,_loc11_,1));
            _loc3_.push(_loc16_);
            _loc8_ = 1;
            while(_loc8_ <= _loc7_)
            {
               _loc15_ = clone(days[String(_loc8_)]);
               _loc15_.id = _loc16_ + two(_loc8_);
               _loc15_.signinMonth = Number(_loc16_);
               put(_loc4_,"SigninMonth",_loc15_.id,_loc15_);
               _loc8_++;
            }
            _loc13_ = [3,10,18,Math.min(30,_loc7_)];
            _loc8_ = 0;
            while(_loc8_ < _loc13_.length)
            {
               _loc12_ = int(_loc13_[_loc8_]);
               _loc15_ = clone(totals[String(_loc8_ == 3 ? 30 : _loc12_)]);
               _loc15_.id = _loc16_ + "_" + _loc12_;
               _loc15_.signinMonth = Number(_loc16_);
               _loc15_.totalNum = _loc12_;
               put(_loc4_,"SigninMonthTotal",_loc15_.id,_loc15_);
               _loc8_++;
            }
            _loc15_ = clone(helper);
            _loc15_.id = Number(_loc16_);
            _loc15_.name = _loc11_ + "月签到";
            _loc15_.totalDayNum = _loc13_.join(";");
            _loc15_.tips = "当前仅开放普通签到，至尊权益暂不可用";
            _loc15_.tips1 = _loc11_ + "月普通签到；补签及累计领奖截止" + _loc2_.fullYearUTC + "年" + (_loc2_.monthUTC + 1) + "月7日。至尊暂未开放。";
            _loc15_.tips2 = "至尊权益暂不可用，不会扣费";
            put(_loc4_,"SigninMonthHelper",_loc16_,_loc15_);
            _loc15_ = clone(activity);
            _loc15_.id = Number(_loc16_);
            _loc15_.name = _loc11_ + "月签到";
            _loc15_.shelfTime = _loc15_.showShelfTime = stamp(_loc14_,_loc11_,1);
            _loc15_.underTime = _loc15_.showUnderTime = stamp(_loc2_.fullYearUTC,_loc2_.monthUTC + 1,7,true);
            put(_loc4_,"Activity",_loc16_,_loc15_);
            if(param1[_loc16_] == null)
            {
               param1[_loc16_] = {
                  "days":{},
                  "totalReward":{},
                  "zhizun":false
               };
            }
            if(param1[_loc16_].days == null)
            {
               param1[_loc16_].days = {};
            }
            if(param1[_loc16_].totalReward == null)
            {
               param1[_loc16_].totalReward = {};
            }
            param1[_loc16_].zhizun = false;
            _loc6_++;
         }
         cls("models.configs.CommonConfig").signinMonthHelpId = _loc3_.join(";");
         return param1;
      }
   }
}

