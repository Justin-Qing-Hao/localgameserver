package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   import com.ywxgame.models.manager.EveryDaySetting;
   
   public class TeacherVo extends VoBasic
   {
      
      public var studentNum:Number;
      
      public var teacherTime:Number;
      
      public var id:Number;
      
      public var selectTeacherDayNum:Number;
      
      public var rewardLevel:Number;
      
      public var studentInitNum:Number;
      
      public var noticeNum:Number;
      
      public var manifestoNum:Number;
      
      public var log:String;
      
      public var leaveWordFreeNum:Number;
      
      public var teachingDayNum:Number;
      
      public var learnNum_free:Number;
      
      public var learnNum_ticket:Number;
      
      public var teacherChallengeWeekNum:Number;
      
      public var studentChallengeWeekNum:Number;
      
      public var studentLiking:Number;
      
      public var giveLessonReward:Number;
      
      public function TeacherVo()
      {
         super();
      }
      
      public function get remainSelectTeacherNum() : int
      {
         return selectTeacherDayNum - EveryDaySetting.getIns().apprenticeCnt;
      }
      
      public function get remainMessageNum() : int
      {
         return leaveWordFreeNum - EveryDaySetting.getIns().leaveWordFreeNum;
      }
      
      public function get remainTeachingNum() : int
      {
         return teachingDayNum - EveryDaySetting.getIns().giveLessonCnt;
      }
      
      public function get remainLearnFreeNum() : int
      {
         return learnNum_free - EveryDaySetting.getIns().personFreeLearnNum;
      }
   }
}

