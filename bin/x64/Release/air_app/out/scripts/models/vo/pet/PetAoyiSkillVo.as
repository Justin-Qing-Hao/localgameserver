package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetAoyiSkillVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var trainMax:Number;
      
      public var consume_type:String;
      
      public var consume_count:Number;
      
      public var consume_subType:Number;
      
      public function PetAoyiSkillVo()
      {
         super();
      }
   }
}

