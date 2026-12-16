package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import models.managers.DateModelManager;
   import modules.utils.Unify;
   
   public class SecondPasswordManager extends Singleton
   {
      
      private var expiredTime:Number = 0;
      
      private var havePwd:Boolean = false;
      
      private var question:Array = [];
      
      public var password:String = "";
      
      public function SecondPasswordManager()
      {
         super();
      }
      
      public static function getIns() : SecondPasswordManager
      {
         return Singleton.getIns(SecondPasswordManager);
      }
      
      public function initData(param1:Object) : void
      {
         var _loc2_:Object = null;
         this.removeData();
         if(param1.hasOwnProperty("secondPassword"))
         {
            _loc2_ = param1.secondPassword;
            expiredTime = _loc2_.expiredTime;
            havePwd = _loc2_.havePwd;
            question = _loc2_.question;
            password = "";
         }
      }
      
      public function get resetExpiredTime() : Number
      {
         return expiredTime;
      }
      
      public function get hasSecondPassword() : Boolean
      {
         return havePwd;
      }
      
      public function get questions() : Array
      {
         return question;
      }
      
      public function get isNeedInputPassword() : Boolean
      {
         return havePwd && password == "";
      }
      
      public function get resetRemainTime() : String
      {
         var _loc1_:Number = DateModelManager.getIns().getRemainTime(expiredTime);
         var _loc4_:Array = DateModelManager.getIns().getRemainDayHoursMinute(_loc1_);
         var _loc5_:int = int(_loc4_[0]);
         var _loc3_:int = int(_loc4_[1]);
         var _loc2_:int = int(_loc4_[2]);
         if(_loc5_ > 0)
         {
            return "剩余等待时间：" + _loc5_ + "天" + _loc3_ + "小时";
         }
         if(_loc3_ > 0)
         {
            return "剩余等待时间：" + _loc3_ + "小时";
         }
         if(_loc2_ >= 0)
         {
            return "剩余等待时间：1小时";
         }
         return Unify.tip(672);
      }
      
      private function removeData() : void
      {
         expiredTime = 0;
         havePwd = false;
         question = [];
         password = "";
      }
   }
}

