package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetRecommendVo extends VoBasic
   {
      
      public var consume_subType:Number;
      
      public var sex:Number;
      
      public var id:String;
      
      public var petId:Number;
      
      public var petLibId:String;
      
      public var consume_type:Number;
      
      public var quality:Number;
      
      public var consume_count:Number;
      
      public function PetRecommendVo()
      {
         super();
      }
   }
}

