package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class ChangeJobVo extends VoBasic
   {
      
      public var roleLev:Number;
      
      public var dungeonId:Number;
      
      public var name:String;
      
      public var id:Number;
      
      public var targetId:String;
      
      public var targetName:String;
      
      public var skillId:String;
      
      public var consume_type:String;
      
      public var consume_subType:String;
      
      public var consume_count:String;
      
      public var isOpen:int;
      
      public var showSkill:String;
      
      public var roleGrade:int;
      
      public var side:int;
      
      public function ChangeJobVo()
      {
         super();
      }
   }
}

