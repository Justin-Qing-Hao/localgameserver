package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class TreeWaterVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var activityId:Number;
      
      public var plantGrade:Array;
      
      public var gradeName:Array;
      
      public var gradeGrowth:Array;
      
      public var gradeRewardId:Array;
      
      public var treeWater1Growth:Number;
      
      public var treeWater2Growth:Number;
      
      public var treeWater1DayMax:Number;
      
      public var tenWaterGame:Array;
      
      public var rewardIcon:Array;
      
      public var rewardTips:Array;
      
      public var tenWaterDayNum:int;
      
      public var tenWaterLevel:String;
      
      public var url:String;
      
      public function TreeWaterVo()
      {
         super();
      }
      
      public function getData(param1:int) : Array
      {
         var _loc10_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:int = 0;
         var _loc8_:Object = null;
         var _loc11_:Array = [];
         var _loc4_:Array = tenWaterLevel.split(";");
         var _loc3_:Array = [1,2,3,4];
         var _loc5_:Array = _loc4_[param1].split(",");
         var _loc7_:int = 0;
         _loc10_ = 0;
         while(_loc10_ < _loc5_.length)
         {
            _loc7_ += int(_loc5_[_loc10_]);
            _loc10_++;
         }
         _loc7_ = 36 - _loc7_;
         _loc3_.unshift(0);
         _loc5_.unshift(_loc7_);
         _loc10_ = 0;
         while(_loc10_ < _loc5_.length)
         {
            _loc6_ = int(_loc5_[_loc10_]);
            _loc9_ = 0;
            while(_loc9_ < _loc6_)
            {
               _loc8_ = {"water":_loc3_[_loc10_]};
               _loc11_.push(_loc8_);
               _loc9_++;
            }
            _loc10_++;
         }
         var _loc2_:Array = [];
         while(_loc11_.length > 0)
         {
            _loc10_ = Math.floor(Math.random() * _loc11_.length);
            _loc2_.push(_loc11_[_loc10_]);
            _loc11_.splice(_loc10_,1);
         }
         return _loc2_;
      }
   }
}

