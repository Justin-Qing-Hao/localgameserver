package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetPerksVo extends VoBasic
   {
      
      public var id:String;
      
      public var name:String;
      
      public var type:Number;
      
      public var buffId:Number;
      
      public var attributeT1:String;
      
      public var attributeV1:Number;
      
      public var resourceId:Number;
      
      public var boneValue:Number;
      
      public var describe:String;
      
      public var cd:Number;
      
      public var order:Number;
      
      public function PetPerksVo()
      {
         super();
      }
   }
}

