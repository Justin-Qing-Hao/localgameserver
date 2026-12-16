package com.ywxgame.models.manager
{
   import com.wdcgame.utils.DescribeClass;
   import com.wdcgame.utils.Singleton;
   
   public class DataManager extends Singleton
   {
      
      public function DataManager()
      {
         super();
      }
      
      public function removeData() : void
      {
         var _loc1_:Object = DescribeClass.describe_flash(this);
         for(var _loc2_:String in _loc1_)
         {
            if(_loc1_[_loc2_] == "int")
            {
               this[_loc2_] = 0;
            }
            else if(_loc1_[_loc2_] == "Number")
            {
               this[_loc2_] = 0;
            }
            else if(_loc1_[_loc2_] == "Object")
            {
               this[_loc2_] = {};
            }
         }
      }
   }
}

