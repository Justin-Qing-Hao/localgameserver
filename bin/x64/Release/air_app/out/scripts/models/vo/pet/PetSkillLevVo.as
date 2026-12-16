package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetSkillLevVo extends VoBasic
   {
      
      public var consume_type:String;
      
      public var petLev:Number;
      
      public var level:Number;
      
      public var id:Number;
      
      public var name:String;
      
      public var skillPower:Number;
      
      public var consume_count:Number;
      
      public var isOpen:Number;
      
      public var consume_subType:String;
      
      public function PetSkillLevVo()
      {
         super();
      }
   }
}

