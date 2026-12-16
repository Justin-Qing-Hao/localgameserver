package models.configs
{
   import com.wdcgame.utils.VoBasic;
   
   public class DungeonGradeConfigVO extends VoBasic
   {
      
      public var id:int;
      
      public var dungeonId:int;
      
      public var star_complete:int;
      
      public var star_time:int;
      
      public var star_hitCombo:int;
      
      public var star_hpPercent:Number;
      
      public var propId_1:Array;
      
      public var weight_1:Array;
      
      public var propId_2:Array;
      
      public var weight_2:Array;
      
      public var propId_3:Array;
      
      public var weight_3:Array;
      
      public var treasurePointTicket:Array;
      
      public var treasureItemId:Number;
      
      public var treasureItemNum:Array;
      
      public var treasureShareId:int;
      
      public function DungeonGradeConfigVO()
      {
         super();
      }
      
      public function getFreeBox() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!treasurePointTicket)
         {
            return 0;
         }
         while(_loc2_ < treasurePointTicket.length)
         {
            if(treasurePointTicket[_loc2_] == 0)
            {
               _loc1_++;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function getBoxCount() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!treasureItemNum)
         {
            return 0;
         }
         return this.treasureItemNum.length;
      }
      
      public function getItemCount() : int
      {
         return this.treasureItemNum[0];
      }
      
      public function getTicket() : int
      {
         return treasurePointTicket[0];
      }
      
      public function getProps(param1:int) : Array
      {
         return this["propId_" + param1];
      }
      
      public function open() : void
      {
         treasurePointTicket.shift();
         if(treasureItemNum)
         {
            treasureItemNum.shift();
         }
      }
      
      public function getItemId() : Number
      {
         return this.treasureItemId;
      }
   }
}

