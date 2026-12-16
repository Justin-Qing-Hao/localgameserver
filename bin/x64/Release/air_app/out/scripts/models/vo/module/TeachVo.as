package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class TeachVo extends VoBasic
   {
      
      public var totalTime:Number;
      
      public var id:Number;
      
      public var totalTestNum:Number;
      
      public var failIntegral:Number;
      
      public var freeNum:Number;
      
      public var testPointTicket:Number;
      
      public var sucIntegral:Number;
      
      public var itemId:Number;
      
      public var perItem:Vector.<String>;
      
      public var activityId:Number;
      
      public var propPackageNum:Number;
      
      public function TeachVo()
      {
         super();
      }
   }
}

