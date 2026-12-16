package com.wdcgame.filters
{
   public class FilterVO
   {
      
      private static var _eid:int = 1;
      
      public var id:int;
      
      private var _filter:*;
      
      public var name:String;
      
      public function FilterVO(param1:String, param2:*)
      {
         super();
         this.name = param1;
         this._filter = param2;
         this.id = ++_eid;
      }
      
      public function get filter() : *
      {
         return _filter;
      }
   }
}

