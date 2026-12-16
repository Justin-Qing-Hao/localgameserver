package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class ConsumerGiftVo extends VoBasic
   {
      
      public var id:Number;
      
      public var consumeTicket:Number;
      
      public var type:Number;
      
      public var subType:String;
      
      public var count:Number;
      
      public var activityId:Number;
      
      public var showType:Number;
      
      public function ConsumerGiftVo()
      {
         super();
      }
   }
}

