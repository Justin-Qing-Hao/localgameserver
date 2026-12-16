package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class WorkersRewardVo extends VoBasic
   {
      
      public var workersMoney:Number;
      
      public var count:Number;
      
      public var id:Number;
      
      public var subType:Number;
      
      public var type:String;
      
      public var beyondPercent:Number;
      
      public var rewardType:Number;
      
      public var hasReward:Number = 0;
      
      public function WorkersRewardVo()
      {
         super();
      }
   }
}

