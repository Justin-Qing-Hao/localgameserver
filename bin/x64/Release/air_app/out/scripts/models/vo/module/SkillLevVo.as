package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class SkillLevVo extends VoBasic
   {
      
      public var id:int;
      
      public var level:int;
      
      public var name:String;
      
      public var roleLev:int;
      
      public var consume_type:String;
      
      public var consume_subType:String;
      
      public var consume_count:String;
      
      public function SkillLevVo()
      {
         super();
      }
   }
}

