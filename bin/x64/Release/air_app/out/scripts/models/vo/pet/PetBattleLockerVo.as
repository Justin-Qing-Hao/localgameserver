package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetBattleLockerVo extends VoBasic
   {
      
      public var id:Number;
      
      public var sex:Number;
      
      public var petId:Number;
      
      public var facadeId:Number;
      
      public var name:String;
      
      public var petElfId:String;
      
      public var level_PVE:String;
      
      public var consumeId_PVE:String;
      
      public var level_PVP:String;
      
      public var consumeId_PVP:String;
      
      public function PetBattleLockerVo()
      {
         super();
      }
   }
}

