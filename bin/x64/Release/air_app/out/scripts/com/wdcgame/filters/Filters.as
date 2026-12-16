package com.wdcgame.filters
{
   public class Filters
   {
      
      private var _filters:Vector.<FilterVO>;
      
      public function Filters()
      {
         super();
         this._filters = new Vector.<FilterVO>();
      }
      
      public function push(param1:FilterVO) : void
      {
         this._filters.push(param1);
      }
      
      public function has(param1:FilterVO) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this._filters.length)
         {
            if(this._filters[_loc2_].name == param1.name)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function get filters() : Array
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         _loc2_ = 0;
         while(_loc2_ < this._filters.length)
         {
            _loc1_.push(this._filters[_loc2_].filter);
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function remove(param1:Object) : void
      {
         var _loc2_:int = 0;
         if(param1)
         {
            _loc2_ = 0;
            while(_loc2_ < this._filters.length)
            {
               if(this._filters[_loc2_].id == param1.id)
               {
                  this._filters.splice(_loc2_,1);
                  break;
               }
               _loc2_++;
            }
         }
      }
      
      public function removeByName(param1:String) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this._filters.length)
         {
            if(this._filters[_loc2_].name == param1)
            {
               this.remove(this._filters[_loc2_]);
               break;
            }
            _loc2_++;
         }
      }
   }
}

