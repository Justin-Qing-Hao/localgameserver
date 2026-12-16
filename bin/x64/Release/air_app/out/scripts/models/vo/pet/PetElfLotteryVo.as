package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetElfLotteryVo extends VoBasic
   {
      
      public var describe:String;
      
      public var probability:String;
      
      public var bagLimit:Number;
      
      public var id:Number;
      
      public var wishNum:Number;
      
      public var wishDayMaxNum:Number;
      
      public var consume_type:String;
      
      public var icon:String;
      
      public var isOpen:Number;
      
      public var rewardId:String;
      
      public var vipFreeNum:String;
      
      public var wishRewardId:String;
      
      public var vipOpen:String;
      
      public var consume_count:String;
      
      public var name:String;
      
      public var icon1:String = "";
      
      public var level:Number;
      
      public var petElfLotteryDayNum:Number;
      
      public var consume_subType:String;
      
      public function PetElfLotteryVo()
      {
         super();
      }
   }
}

