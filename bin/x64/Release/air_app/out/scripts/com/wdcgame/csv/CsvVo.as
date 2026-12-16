package com.wdcgame.csv
{
   import com.wdcgame.utils.StringUtil;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   
   public class CsvVo
   {
      
      private var _fieldNames:Array;
      
      private var _filedDatas:Dictionary;
      
      private var _primaryKey:String;
      
      public function CsvVo()
      {
         super();
         _fieldNames = [];
         _filedDatas = new Dictionary();
      }
      
      public function parseBytes(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc3_:String = null;
         if(!param1)
         {
            return;
         }
         var _loc2_:String = param1.readMultiByte(param1.length,"gb2312");
         var _loc4_:Array = _loc2_.split("\n");
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc5_];
            _loc3_ = StringUtil.trim(_loc3_);
            _loc4_[_loc5_] = _loc3_;
            _loc5_++;
         }
         parse(_loc4_);
      }
      
      public function parse(param1:Array) : void
      {
         var _loc2_:Array = null;
         var _loc3_:String = null;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc4_:String = param1.shift();
         _fieldNames = _loc4_.split(",");
         var _loc7_:int = -1;
         if(_primaryKey)
         {
            _loc7_ = _fieldNames.indexOf(_primaryKey);
         }
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc3_ = param1[_loc6_];
            if(_loc3_ != "")
            {
               _loc2_ = _loc3_.split(",");
               if(_primaryKey)
               {
                  _loc5_ = _loc2_[_loc7_];
                  _filedDatas[_loc5_] = _loc2_;
               }
            }
            _loc6_++;
         }
      }
      
      public function getRecordByFieldName(param1:String, param2:String) : Array
      {
         if(_primaryKey)
         {
            return _filedDatas[param2];
         }
         var _loc3_:int = _fieldNames.indexOf(param1);
         if(_loc3_ < 0)
         {
            throw new Error("找不到=" + param1);
         }
         return null;
      }
      
      public function setPrimaryKey(param1:String) : void
      {
         _primaryKey = param1;
      }
      
      public function get fieldNames() : Array
      {
         return _fieldNames;
      }
      
      public function get filedDatas() : Dictionary
      {
         return _filedDatas;
      }
   }
}

