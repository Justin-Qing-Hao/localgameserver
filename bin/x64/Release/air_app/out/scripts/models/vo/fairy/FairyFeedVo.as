package models.vo.fairy
{
   import com.wdcgame.utils.VoBasic;
   import models.managers.DateModelManager;
   
   public class FairyFeedVo extends VoBasic
   {
      
      public var consume_count:Number;
      
      public var critRate:Number;
      
      public var fairyExpAddRate:Number;
      
      public var consume_subType:String;
      
      public var consume_type:String;
      
      public var feedDayNum:Number;
      
      public var fairyExpAdd:Number;
      
      public var id:Number;
      
      public var feedDayNum_Activity:Number;
      
      public var activityId:Number;
      
      public function FairyFeedVo()
      {
         super();
      }
      
      public function getFeedDayNum() : int
      {
         var _loc1_:Number = feedDayNum;
         if(DateModelManager.getIns().isTimeWithinByActivityId(activityId))
         {
            _loc1_ = feedDayNum_Activity;
         }
         return _loc1_;
      }
   }
}

