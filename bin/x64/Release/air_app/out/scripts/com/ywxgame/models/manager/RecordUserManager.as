package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.RecordUserVo;
   import models.GameData;
   import modules.utils.Unify;
   
   public class RecordUserManager extends Singleton
   {
      
      private var recordUserVos:Vector.<RecordUserVo>;
      
      private var _currentRecordVo:RecordUserVo;
      
      private var _useId:int;
      
      private var _useName:String;
      
      private var _ticket:int;
      
      private var _yuanbao:int;
      
      private var _jingshu:int;
      
      private var _recordCount:int;
      
      private var _rechargeMoney:int;
      
      private var _rechargeMoney2:int;
      
      private var _totalRechargeMoney:int;
      
      private var _createTime:Number;
      
      private var _criticism:Object = {};
      
      private var _smallRecharge:Object = {};
      
      private var status:int;
      
      private var _safeLev:int;
      
      public var loginIp:String;
      
      public var newRoleVote:int = 0;
      
      public var vote:Object = {};
      
      public var actFreeGifts:Object = {};
      
      public function RecordUserManager()
      {
         super();
      }
      
      public static function getIns() : RecordUserManager
      {
         return Singleton.getIns(RecordUserManager);
      }
      
      public function init(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:RecordUserVo = null;
         status = param1.status;
         recordUserVos = new Vector.<RecordUserVo>();
         GameData.isActivate = 1;
         _loc3_ = 0;
         while(_loc3_ < param1.records.length)
         {
            _loc2_ = new RecordUserVo();
            _loc2_.buildFromObject(param1.records[_loc3_]);
            if(status == 0)
            {
               _loc2_.status = 3;
               _loc2_.blockTime = 32503651200000;
            }
            recordUserVos.push(_loc2_);
            _loc3_++;
         }
         _useId = param1.uid;
         _useName = param1.name;
         _ticket = param1.ticket;
         _yuanbao = param1.yuanbao;
         _recordCount = param1.recordCount;
         _rechargeMoney = param1.rechargeMoney;
         _rechargeMoney2 = param1.rechargeMoney2;
         _totalRechargeMoney = param1.totalRechargeMoney;
         _jingshu = param1.jingshu;
         _createTime = param1.createTime;
         _safeLev = param1.safeLev || 0;
         _smallRecharge = param1.smallRecharge || {};
         loginIp = param1.loginIp || "无数据";
         newRoleVote = param1.newRoleVote || 0;
         actFreeGifts = param1.actFreeGifts || {};
         Unify.log("safeLev=" + param1.safeLev);
         Unify.log("GM=" + param1.gmLevel);
         Unify.criticism(param1);
         if(param1.criticism)
         {
            _criticism = param1.criticism;
         }
         SecondPasswordManager.getIns().initData(param1);
      }
      
      public function get data() : Vector.<RecordUserVo>
      {
         return recordUserVos;
      }
      
      public function removeRecordByIndex(param1:int) : void
      {
         var _loc2_:RecordUserVo = recordUserVos[param1];
         _loc2_.status = 0;
         _loc2_.p1 = _loc2_.p2 = null;
      }
      
      public function getRecordCount() : int
      {
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:RecordUserVo = null;
         _loc3_ = 0;
         while(_loc3_ < recordUserVos.length)
         {
            _loc2_ = recordUserVos[_loc3_];
            if(_loc2_.status != 0)
            {
               _loc1_++;
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function getRecordByIndex(param1:int) : RecordUserVo
      {
         return recordUserVos[param1];
      }
      
      public function get currentRecordVo() : RecordUserVo
      {
         return _currentRecordVo;
      }
      
      public function set currentRecordVo(param1:RecordUserVo) : void
      {
         _currentRecordVo = param1;
      }
      
      public function setUseName(param1:String) : void
      {
         _useName = param1;
      }
      
      public function get useId() : int
      {
         return _useId;
      }
      
      public function get useName() : String
      {
         return Unify.getSimpleString(_useName);
      }
      
      public function get ticket() : int
      {
         return _ticket;
      }
      
      public function get yuanbao() : int
      {
         return _yuanbao;
      }
      
      public function get jingshu() : int
      {
         return _jingshu;
      }
      
      public function get criticism() : Object
      {
         return _criticism;
      }
      
      public function get rechargeMoney() : int
      {
         return _rechargeMoney;
      }
      
      public function get rechargeMoney2() : int
      {
         return _rechargeMoney2;
      }
      
      public function get totalRechargeMoney() : int
      {
         return _totalRechargeMoney;
      }
      
      public function get createTime() : Number
      {
         return _createTime;
      }
      
      public function get smallRecharge() : Object
      {
         return _smallRecharge;
      }
      
      public function updateSmallRecharge(param1:Object) : void
      {
         _smallRecharge = param1;
      }
      
      public function updateRecordCount(param1:int) : void
      {
         _recordCount = param1;
      }
      
      public function get recordCount() : int
      {
         return _recordCount;
      }
      
      public function get safeLev() : int
      {
         return _safeLev;
      }
   }
}

