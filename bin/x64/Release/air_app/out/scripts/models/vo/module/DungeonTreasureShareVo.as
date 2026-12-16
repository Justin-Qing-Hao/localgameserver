package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class DungeonTreasureShareVo extends VoBasic
   {
      
      public var initChallengeNum:Number;
      
      public var zeroChallenge:Number;
      
      public var challengeNumDaily:Number;
      
      public var id:Number;
      
      public var purchaseTicket:Number;
      
      public var challengeNumMax:Number;
      
      public var shareDailyDungeonId:Vector.<Number>;
      
      public var openModule:String;
      
      public var consumePropId:Number;
      
      public var consumePropNumMax:Number;
      
      public function DungeonTreasureShareVo()
      {
         super();
      }
   }
}

