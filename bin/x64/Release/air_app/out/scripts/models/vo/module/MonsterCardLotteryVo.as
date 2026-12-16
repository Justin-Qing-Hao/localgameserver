package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class MonsterCardLotteryVo extends VoBasic
   {
      
      public var consume_subType:String;
      
      public var vipFreeNum:String;
      
      public var consume_type:String;
      
      public var type:Number;
      
      public var probability:Number;
      
      public var order:String;
      
      public var id:Number;
      
      public var rewardID:String;
      
      public var consume_count:String;
      
      public var probabilityShow:String;
      
      public var icon:String;
      
      public var roleLevel:int = 0;
      
      public var dungeonId:String;
      
      public var bagLimit:int;
      
      public var monsterCardLotteryDayNum:int;
      
      public function MonsterCardLotteryVo()
      {
         super();
      }
   }
}

