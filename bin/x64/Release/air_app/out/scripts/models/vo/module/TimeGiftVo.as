package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class TimeGiftVo extends VoBasic
   {
      
      public var id:int;
      
      public var type:String;
      
      public var subType:String;
      
      public var count:String;
      
      public var mysteryShopNum:int;
      
      public var doubleReceiveTicket:int;
      
      public var mysteryShopNumMax:int;
      
      public var timeEnergyMax:int;
      
      public var sweepEnergyMax:int;
      
      public function TimeGiftVo()
      {
         super();
      }
   }
}

