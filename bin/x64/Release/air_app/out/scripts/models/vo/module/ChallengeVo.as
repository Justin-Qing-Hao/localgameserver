package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class ChallengeVo extends VoBasic
   {
      
      public var challengeAgainTicket:Number;
      
      public var id:Number;
      
      public var jjcWinMoney:Number;
      
      public var jjcFailureMoney:Number;
      
      public var featsIndex:Number;
      
      public var jjcChallengeFindBackTicket:Number;
      
      public var jjcChallengeNum:String;
      
      public var sweepPower:Number;
      
      public var sweep_tpye:String;
      
      public var sweep_subType:String;
      
      public var sweep_count:Number;
      
      public function ChallengeVo()
      {
         super();
      }
   }
}

