package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class TeacherLearnVo extends VoBasic
   {
      
      public var id:Number;
      
      public var free_buffId:Number;
      
      public var likingAll:Number;
      
      public var ticket_buffId:String;
      
      public var learn_subType:String;
      
      public var learn_type:String;
      
      public var describe_free:String;
      
      public var describe_ticket:String;
      
      public var liking_free:Number;
      
      public var liking_ticket:Number;
      
      public var probability:String;
      
      public var learn_count:Number;
      
      public var learn_ticket:Number;
      
      public function TeacherLearnVo()
      {
         super();
      }
   }
}

