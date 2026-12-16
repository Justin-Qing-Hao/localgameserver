package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetWorldCupGroupHelperVo extends VoBasic
   {
      
      public var id:Number;
      
      public var group:Number;
      
      public var petArena:Number;
      
      public var mailId:Number;
      
      public var area:Number;
      
      public var reportIntTime:Number;
      
      public var resultTime_group0:String;
      
      public var resultTime_group1:String;
      
      public var resultTime_group2:String;
      
      public var resultTime_group3:String;
      
      public var resultTime_group4:String;
      
      public var showTime_group0:String;
      
      public var showTime_group1:String;
      
      public var showTime_group2:String;
      
      public var showTime_group3:String;
      
      public var showTime_group4:String;
      
      public var jingcaiTime_group0:String;
      
      public var jingcaiTime_group1:String;
      
      public var jingcaiTime_group2:String;
      
      public var jingcaiTime_group3:String;
      
      public var jingcaiTime_group4:String;
      
      public var stopTime_group0:String;
      
      public var stopTime_group1:String;
      
      public var stopTime_group2:String;
      
      public var stopTime_group3:String;
      
      public var stopTime_group4:String;
      
      public var guessShow:String = "";
      
      public function PetWorldCupGroupHelperVo()
      {
         super();
      }
      
      public function get gapTime() : Number
      {
         return reportIntTime * 1000;
      }
   }
}

