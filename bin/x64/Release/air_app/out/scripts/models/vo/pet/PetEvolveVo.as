package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetEvolveVo extends VoBasic
   {
      
      public var reHpQualificationAdd:Number;
      
      public var evolveLevel:Number;
      
      public var id:Number;
      
      public var devHorseSkillId:Number;
      
      public var consume_count:String;
      
      public var consume_type:String;
      
      public var consume_subType:String;
      
      public var atkQualificationAdd:Number;
      
      public var petId:Number;
      
      public var defQualificationAdd:Number;
      
      public var devPetSkillId:Number;
      
      public var hpQualificationAdd:Number;
      
      public var targetId:Number;
      
      public var trainMax:Number;
      
      public function PetEvolveVo()
      {
         super();
      }
   }
}

