package com.wdcgame.engine.model
{
   public class ReviveParam
   {
      
      private var _p1:Boolean;
      
      private var _p2:Boolean;
      
      private var _free:Boolean;
      
      private var _item:Number;
      
      private var _reviveP:int = 0;
      
      private var _itemNum:int;
      
      private var _reviveNum:int;
      
      public var backFunc:Function;
      
      private var _isBuy:Boolean;
      
      public var backCode:int;
      
      public var error:String;
      
      private var _type:int = -1;
      
      private var _canReviveAuto:Boolean;
      
      public function ReviveParam(param1:Boolean, param2:Boolean, param3:Boolean, param4:Number, param5:int, param6:int, param7:Boolean, param8:Boolean)
      {
         super();
         this._canReviveAuto = param8;
         this._isBuy = param7;
         this._reviveNum = param6;
         this._itemNum = param5;
         this._item = param4;
         this._free = param3;
         this._p2 = param2;
         this._p1 = param1;
      }
      
      public function get reviveNum() : int
      {
         return _reviveNum;
      }
      
      public function get itemNum() : int
      {
         return _itemNum;
      }
      
      public function get reviveP() : int
      {
         return _reviveP;
      }
      
      public function get Type() : int
      {
         if(_type > 0)
         {
            return _type;
         }
         if(_free)
         {
            return 1;
         }
         if(this._isBuy)
         {
            return 3;
         }
         if(this._canReviveAuto)
         {
            return 5;
         }
         if(this._item > 0)
         {
            return 2;
         }
         return 0;
      }
      
      public function set Type(param1:int) : void
      {
         _type = param1;
      }
      
      public function get Num() : int
      {
         var _loc1_:int = 0;
         if(_p1)
         {
            _loc1_++;
         }
         if(_p2)
         {
            _loc1_++;
         }
         return _loc1_;
      }
      
      public function SetReviveP(param1:int) : void
      {
         _reviveP = param1;
      }
   }
}

