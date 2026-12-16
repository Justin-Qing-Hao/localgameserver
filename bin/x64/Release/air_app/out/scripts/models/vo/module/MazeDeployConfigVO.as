package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class MazeDeployConfigVO extends VoBasic
   {
      
      public var id:Number;
      
      public var mazeReward:String;
      
      public var rewardTicket:String;
      
      public var mazePointMax:String;
      
      public var initialize:String;
      
      public var depleteSupply:Number;
      
      public var RewardMax:Number;
      
      public var roleLevel:int;
      
      public var MazeStandard:Number;
      
      public var MazeLimit:Number;
      
      public var MazePercentage:Number;
      
      public var MazeLimitPercentage:Number;
      
      public var lineSize:int;
      
      public var lineColor:uint;
      
      public var hGap:int;
      
      public var vGap:int;
      
      public var resetTime:Number;
      
      public var iconTip:String;
      
      public function MazeDeployConfigVO()
      {
         super();
      }
   }
}

