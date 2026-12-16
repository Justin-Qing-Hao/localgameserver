package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetChallengDungeonVo extends VoBasic
   {
      
      public var id:Number;
      
      public var prevId:Number;
      
      public var nextId:Number;
      
      public var layerId:Number;
      
      public var name:String;
      
      public var icon:String;
      
      public var dungeonId:Number;
      
      public var recommendPower:Number;
      
      public var rewardId:Number;
      
      public var dailyCountMax:Number;
      
      public var elfid:String;
      
      public var monsterId:String;
      
      public var monsterIds:Array = [];
      
      public var elfIds:Array = [];
      
      public var isLastStage:Boolean;
      
      public function PetChallengDungeonVo()
      {
         super();
      }
   }
}

