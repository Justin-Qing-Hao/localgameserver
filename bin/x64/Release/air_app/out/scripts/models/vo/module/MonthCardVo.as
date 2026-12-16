package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class MonthCardVo extends VoBasic
   {
      
      public var name:String;
      
      public var count:Number;
      
      public var id:Number;
      
      public var usefulLife:Number;
      
      public var underTime:String;
      
      public var returnTotalYuanBao:Number;
      
      public var subType:String;
      
      public var shelfTime:String;
      
      public var dailyYuanBao:Number;
      
      public var backYuanBao:Number;
      
      public var type:String;
      
      public var icon:String;
      
      public var expiredTime:Number = 0;
      
      public var remainDay:Number = -1;
      
      public var monthType:Number = 1;
      
      public function MonthCardVo()
      {
         super();
      }
   }
}

