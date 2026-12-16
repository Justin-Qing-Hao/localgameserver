package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class CampAgainstVo extends VoBasic
   {
      
      public var id:Number;
      
      public var activityId:Number;
      
      public var name:String;
      
      public var heatLevel:String;
      
      public var heatPoint:String;
      
      public var heatReward:String;
      
      public var heatPersonal:Number;
      
      public var doubleTicket:Number;
      
      public var type:String;
      
      public var subType:String;
      
      public var count:Number;
      
      public var openModule:String;
      
      public var heat:String;
      
      public var probability:String;
      
      public var describe:String;
      
      public var describe1:String;
      
      public var reward_activityId:Number;
      
      public var successRewardId:Number;
      
      public var failRewardId:Number;
      
      public function CampAgainstVo()
      {
         super();
      }
   }
}

