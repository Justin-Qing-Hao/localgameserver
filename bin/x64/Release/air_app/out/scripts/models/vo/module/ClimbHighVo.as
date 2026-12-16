package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class ClimbHighVo extends VoBasic
   {
      
      public var id:Number;
      
      public var distanceMin:Number;
      
      public var challengeAgainTicket:Number;
      
      public var propPackageNum:Number;
      
      public var distanceMax:Number;
      
      public var perItem:Vector.<String>;
      
      public var perScore:String;
      
      public var hightDistance:Number;
      
      public var activityId:Number;
      
      public var freeNum:Number;
      
      public var jumpHigh:Number;
      
      public var itemId:Number;
      
      public function ClimbHighVo()
      {
         super();
      }
   }
}

