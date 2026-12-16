package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class HolidayWelfareHelperVo extends VoBasic
   {
      
      public var id:Number;
      
      public var activityId:Number;
      
      public var activityTimeId:Array;
      
      public var oneHolidayMoney:Number;
      
      public var open2_subType:String;
      
      public var open2_type:String;
      
      public var open2_count:String;
      
      public var open2_ticket:Number;
      
      public var holidayMoneyTicket:Number;
      
      public var levelMax:Number;
      
      public var weekNum:Number;
      
      public var labelNames:String;
      
      public var prevChangeId:Number;
      
      public var changeId:Number;
      
      public var changeId_1:Number;
      
      public var initTask_1:String;
      
      public var initTask_2:String;
      
      public var initTask_3:String;
      
      public var initTask_4:String;
      
      public var initTask_5:String;
      
      public var initTask_6:String;
      
      public var initTask_7:String;
      
      public var initTask_8:String;
      
      public var isShowActivity:String;
      
      public var bgFrameName:String = "s31";
      
      public var icon:String = "";
      
      public function HolidayWelfareHelperVo()
      {
         super();
      }
   }
}

