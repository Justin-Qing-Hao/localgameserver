package localmonthcard
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   
   public final class MonthCardBridge
   {
      
      public function MonthCardBridge()
      {
         super();
      }
      
      private static function cls(param1:String) : Object
      {
         return getDefinitionByName(param1);
      }
      
      private static function two(param1:int) : String
      {
         return param1 < 10 ? "0" + param1 : String(param1);
      }
      
      private static function now() : Number
      {
         return Number(cls("models.GameData").serverTime);
      }
      
      private static function day(param1:Number) : String
      {
         var _loc2_:Date = new Date(param1 + 28800000);
         return _loc2_.fullYearUTC + two(_loc2_.monthUTC + 1) + two(_loc2_.dateUTC);
      }
      
      private static function stamp(param1:Number) : String
      {
         var _loc2_:Date = new Date(param1 + 28800000);
         return _loc2_.fullYearUTC + "-" + two(_loc2_.monthUTC + 1) + "-" + two(_loc2_.dateUTC) + " " + two(_loc2_.hoursUTC) + ":" + two(_loc2_.minutesUTC);
      }
      
      private static function state() : Object
      {
         return cls("modules.monthCard.model.MonthCardProxy").monthCardData;
      }
      
      public static function stats() : Object
      {
         var _loc6_:Object = null;
         var _loc3_:Object = state();
         var _loc5_:Number = now();
         var _loc1_:String = day(_loc5_);
         var _loc2_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:Array = cls("models.vo.module.ItemVoManager").getIns().getConfigVosByKey("MonthCard");
         for each(var _loc4_:Object in _loc7_)
         {
            _loc4_.expiredTime = 0;
            _loc4_.remainDay = -1;
            if(!(_loc4_.id < 1 || _loc4_.id > 4 || _loc3_ == null))
            {
               _loc6_ = _loc3_[String(_loc4_.id)];
               if(_loc6_ != null)
               {
                  _loc4_.expiredTime = Number(_loc6_.expiredTime);
                  if(!(!isFinite(_loc5_) || _loc5_ <= 0 || !isFinite(_loc4_.expiredTime) || _loc5_ >= _loc4_.expiredTime))
                  {
                     _loc4_.remainDay = Math.floor((_loc4_.expiredTime - _loc5_) / 86400000);
                     _loc2_ += int(_loc4_.dailyYuanBao);
                     if(_loc6_.history != null && _loc6_.history.hasOwnProperty(_loc1_))
                     {
                        _loc8_ += int(_loc4_.dailyYuanBao);
                     }
                  }
               }
            }
         }
         return {
            "canCount":_loc2_,
            "getCount":_loc8_
         };
      }
      
      public static function configs() : Array
      {
         stats();
         var _loc1_:Array = [];
         var _loc3_:Array = cls("models.vo.module.ItemVoManager").getIns().getConfigVosByKey("MonthCard");
         for each(var _loc2_:Object in _loc3_)
         {
            if(!(_loc2_.id < 1 || _loc2_.id > 4))
            {
               if(!(_loc2_.underTime != "-1" && _loc2_.remainDay < 0 && !cls("models.managers.DateModelManager").getIns().isTimeWithinByObj(_loc2_)))
               {
                  _loc1_.push(_loc2_);
               }
            }
         }
         cls("modules.utils.Unify").arraySortByParam(_loc1_,"remainDay",true);
         return _loc1_;
      }
      
      public static function panel(param1:MovieClip, param2:TextField) : void
      {
         if(param1 != null && param1["btn2"] != null)
         {
            param1["btn2"].visible = false;
            param1["btn2"].mouseEnabled = false;
         }
         if(param2 != null)
         {
            param2.text = "";
            param2.visible = false;
            param2.mouseEnabled = false;
            param2.height = 0;
         }
      }
      
      public static function cardText(param1:Object, param2:TextField) : void
      {
         if(param1 == null || param2 == null)
         {
            return;
         }
         param2.htmlText = "购买/续期即送：" + param1.backYuanBao + "元宝<br>每日可领取：" + param1.dailyYuanBao + "元宝<br><font color=\'#FFFF00\'>价格：" + param1.count + "点券</font>";
      }
      
      public static function cardTime(param1:Object, param2:TextField, param3:SimpleButton) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc5_:Number = Number(param1.expiredTime);
         var _loc4_:Number = now();
         if(param2 != null)
         {
            param2.x = 245;
            param2.width = 198;
            param2.defaultTextFormat = new TextFormat(null,12,16737792);
            param2.text = _loc5_ > _loc4_ ? "到期 " + stamp(_loc5_) + " 北京" : (_loc5_ > 0 ? "已到期，可重新购买" : "购买后生效，有效30天");
         }
         if(param3 != null)
         {
            param3.enabled = !(_loc5_ > _loc4_ && _loc5_ - _loc4_ + 2592000000 > 7776000000);
            param3.mouseEnabled = param3.enabled;
            param3.alpha = param3.enabled ? 1 : 0.5;
         }
      }
      
      public static function help(param1:DisplayObject) : void
      {
         cls("org.moon.TipsManager").getIns().showSimple("月卡仅属于当前存档。\n购买或续期扣除配置点券，并立即返还元宝。\n有效期自购买时刻起30×24小时；续期从原到期时刻增加，剩余最多90天。\n有效期内按北京时间每天可领一次每日元宝，错过不补领。\n速通月卡效果尚未完整接入，暂不售卖。",param1);
      }
      
      public static function tip(param1:Object, param2:DisplayObject) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc3_:String = param1.name + "\n购买/续期即送" + param1.backYuanBao + "元宝；每日" + param1.dailyYuanBao + "元宝\n有效期30×24小时，仅当前存档。";
         if(Number(param1.expiredTime) > 0)
         {
            _loc3_ += "\n到期：" + stamp(Number(param1.expiredTime)) + "（北京时间）";
         }
         cls("org.moon.TipsManager").getIns().showSimple(_loc3_,param2);
      }
   }
}

