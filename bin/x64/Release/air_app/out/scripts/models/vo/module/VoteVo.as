package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class VoteVo extends VoBasic
   {
      
      public var id:Number;
      
      public var roleId:Number;
      
      public var roleName:String;
      
      public var power:Number;
      
      public var voteNum:Number;
      
      public var activityId:Number;
      
      public var voteTitle:String;
      
      public var voteText1:String;
      
      public var voteText2:String;
      
      public var voteText3:String;
      
      public function VoteVo()
      {
         super();
      }
   }
}

