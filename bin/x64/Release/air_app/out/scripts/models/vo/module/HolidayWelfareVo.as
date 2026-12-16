package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class HolidayWelfareVo extends VoBasic
   {
      
      public var id:Number;
      
      public var type:String;
      
      public var count:String;
      
      public var subType:String;
      
      public var holidayMoney:Number;
      
      public var levelType:Number;
      
      public function HolidayWelfareVo()
      {
         super();
      }
      
      public function get level() : int
      {
         return int(String(id).substr(1));
      }
   }
}

