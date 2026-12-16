package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class CyclicTrialVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var dungeonId:String;
      
      public var activityId:Number;
      
      public var timeMax:Number;
      
      public var cyclicTrialNum:Number;
      
      public var describe:String;
      
      public var icon:String;
      
      public var voteName:String;
      
      public var isVoteOpen:Number;
      
      public var voteMaxNum:Number;
      
      public var voteFloor:Number;
      
      public var showFloor:Number;
      
      public function CyclicTrialVo()
      {
         super();
      }
   }
}

