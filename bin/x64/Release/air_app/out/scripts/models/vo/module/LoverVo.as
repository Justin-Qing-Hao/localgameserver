package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class LoverVo extends VoBasic
   {
      
      public var id:Number;
      
      public var landing_level:Number;
      
      public var landing_type:String;
      
      public var landing_subType:Number;
      
      public var landing_count:Number;
      
      public var equipment_order:String;
      
      public var icon:String;
      
      public var daily_type:String;
      
      public var daily_subType:Number;
      
      public var daily_count:Number;
      
      public var activePoint:Number;
      
      public var loveCodeNum:String;
      
      public var loveCodeExchangeNum:Number;
      
      public var loveCodeTicket:Number;
      
      public var accountTime:Number;
      
      public var activityId:Number;
      
      public var showItem:Array;
      
      public function LoverVo()
      {
         super();
      }
   }
}

