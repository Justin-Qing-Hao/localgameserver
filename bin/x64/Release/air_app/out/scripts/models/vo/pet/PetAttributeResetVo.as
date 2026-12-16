package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetAttributeResetVo extends VoBasic
   {
      
      public var consume_subType:String;
      
      public var consume_count:String;
      
      public var consume_type:String;
      
      public var id:Number;
      
      public var resetType:Number;
      
      public var resetAttr:Number;
      
      public var name:Number;
      
      public var order:Number;
      
      public function PetAttributeResetVo()
      {
         super();
      }
   }
}

