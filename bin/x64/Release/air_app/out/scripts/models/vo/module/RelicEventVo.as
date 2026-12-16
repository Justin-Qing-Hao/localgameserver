package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class RelicEventVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var dungeonId:Number;
      
      public var eventType:Number;
      
      public var successDropId:Number;
      
      public var failDropId:Number;
      
      public var showPropId:String;
      
      public var describe:String;
      
      public function RelicEventVo()
      {
         super();
      }
   }
}

