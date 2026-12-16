package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetQualityUpVo extends VoBasic
   {
      
      public var petId_1:Number;
      
      public var id:Number;
      
      public var itemProbability:Number;
      
      public var petId_2:Number;
      
      public var consume_subType:Number;
      
      public var consume_count:Number;
      
      public var describe:String;
      
      public var consume_type:String;
      
      public var targetPetId:Number;
      
      public var petLevel:Number;
      
      public function PetQualityUpVo()
      {
         super();
      }
   }
}

