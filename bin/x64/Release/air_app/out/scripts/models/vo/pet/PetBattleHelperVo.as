package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetBattleHelperVo extends VoBasic
   {
      
      public var id:Number;
      
      public var pvp:Number;
      
      public var openTimeType:Number;
      
      public var fuluBattleMaxNum:Number;
      
      public var fuluUseMaxNum:Number;
      
      public var tianfuBattleMaxNum:Number;
      
      public var battleCardMaxNum:Number;
      
      public var cardMaxNum:Number;
      
      public var cardWaitMaxNum:Number;
      
      public var battleTime:Number;
      
      public var waitTime:Number;
      
      public var rageTime:Number;
      
      public var rageBuffIds:String;
      
      public var petBattleMoneyDayNum:Number;
      
      public var sucPetBattleMoney:Number;
      
      public var failPetBattleMoney:Number;
      
      public var startBuffIds:String;
      
      public function PetBattleHelperVo()
      {
         super();
      }
   }
}

