package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetCharacterVo extends VoBasic
   {
      
      public var describe:String;
      
      public var phyDef:Number;
      
      public var atk:Number;
      
      public var id:Number;
      
      public var name:String;
      
      public var dodge:Number;
      
      public var critical:Number;
      
      public function PetCharacterVo()
      {
         super();
      }
   }
}

