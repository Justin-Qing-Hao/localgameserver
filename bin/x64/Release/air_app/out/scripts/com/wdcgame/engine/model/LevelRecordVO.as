package com.wdcgame.engine.model
{
   import models.managers.VipModelManager;
   
   public class LevelRecordVO
   {
      
      private var _id:int;
      
      private var _dailyCount:Number;
      
      private var _allCount:Number;
      
      private var _passNum:int;
      
      private var _star:int;
      
      private var _maxStar:int;
      
      private var _levelConfig:LevelConfigVO;
      
      private var _starInfo:int;
      
      private var _maxStarInfo:int;
      
      public function LevelRecordVO(param1:int, param2:int, param3:Number, param4:Number, param5:int, param6:int, param7:LevelConfigVO)
      {
         super();
         this._levelConfig = param7;
         this._passNum = param2;
         this._star = param5;
         this._maxStar = param5;
         this._starInfo = param6;
         this._maxStarInfo = param6;
         if(isNaN(param4))
         {
            param4 = 0;
         }
         this._allCount = param4;
         this._dailyCount = param3;
         this._id = param1;
      }
      
      public function Reset() : void
      {
         this._passNum = 0;
         this._star = 0;
         this._maxStar = 0;
         this._starInfo = 0;
         this._maxStarInfo = 0;
         this._allCount = 0;
         this._dailyCount = 0;
      }
      
      public function get starInfo() : int
      {
         return _starInfo;
      }
      
      public function get levelConfig() : LevelConfigVO
      {
         return _levelConfig;
      }
      
      public function get id() : int
      {
         return _id;
      }
      
      public function get allCount() : Number
      {
         return _allCount;
      }
      
      public function get star() : int
      {
         return _star;
      }
      
      public function dailyFight() : void
      {
         _dailyCount = _dailyCount + 1;
         this._allCount++;
      }
      
      public function update(param1:int, param2:int) : void
      {
         var oldCount:int = 0;
         var newCount:int = 0;
         var bit:int = 0;
         if(_maxStar < param1)
         {
            _maxStar = param1;
            this._star = param1;
            this._maxStarInfo = param2;
            this._starInfo = param2;
         }
         else if(param1 == _maxStar && param1 > 0)
         {
            bit = 1;
            while(bit <= 8)
            {
               if((this._maxStarInfo & bit) != 0)
               {
                  oldCount++;
               }
               if((param2 & bit) != 0)
               {
                  newCount++;
               }
               bit <<= 1;
            }
            if(oldCount < _maxStar && newCount >= param1)
            {
               this._maxStarInfo = param2;
               this._starInfo = param2;
            }
         }
         var _loc6_:LevelRecordVO = this;
         var _loc7_:Number = _loc6_._allCount + 1;
         _loc6_._allCount = _loc7_;
      }
      
      public function addDailyCount(param1:int) : void
      {
         _dailyCount -= param1;
      }
      
      public function get passNum() : int
      {
         return _passNum;
      }
      
      public function get dailyCount() : Number
      {
         return _dailyCount;
      }
      
      public function set dailyCount(param1:Number) : void
      {
         _dailyCount = param1;
      }
      
      public function get dailyCountMax() : Number
      {
         return levelConfig.dailyCountMax;
      }
      
      public function get vipDailyCountMax() : int
      {
         return VipModelManager.getIns().getCountByLevel(this.levelConfig.vipCountMax);
      }
      
      public function Pass() : void
      {
         _passNum = _passNum + 1;
      }
      
      public function hasStar(param1:int) : Boolean
      {
         return (this._maxStarInfo & param1) > 0;
      }
      
      public function updateByObject(param1:Object) : void
      {
         this._passNum = param1.passNum;
         this._dailyCount = param1.dailyCount;
         this._allCount = param1.allCount;
         this._star = param1.star;
         this._maxStar = this._star;
         this._starInfo = param1.starInfo;
         this._maxStarInfo = this._starInfo;
      }
   }
}

