package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   import modules.utils.Unify;
   
   public class ShopVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var type:int;
      
      public var sell_type:String;
      
      public var sell_subType:String;
      
      public var sell_count:String;
      
      public var consume_type:String;
      
      public var consume_subType:String;
      
      public var consume_count:String;
      
      public var shelfTime:String;
      
      public var underTime:String;
      
      public var unionLevel:int;
      
      public var showUnionLevel:int;
      
      public var weekPurchaseMaxNum:int;
      
      public var dayPurchaseMaxNum:int;
      
      public var purchaseMaxNum:int;
      
      public var purchaseMaxNum_double:int;
      
      public var visibleAfterDungeonId:int;
      
      public var hideAfterDungeonId:int;
      
      public var roleConditions:int;
      
      public var showLevel:int;
      
      public var discountItems:String;
      
      public var order:int;
      
      public var originalPrice:int;
      
      public var discount:int;
      
      public var label:int;
      
      public var typeIdCount:String = "-1";
      
      public var tabLabel:int;
      
      public var PetChallengeLayer:int;
      
      public var isOpenMonsterCardId:int;
      
      public var describe:String;
      
      public var type_name:String;
      
      public var type_value:String;
      
      public var isSecondSure:int;
      
      public var extTicket:String;
      
      public var extTicketMaxNum:String;
      
      public function ShopVo()
      {
         super();
      }
      
      public function getSellSubTypeCount() : Array
      {
         return Unify.toIdAndNums(sell_type,sell_subType,sell_count);
      }
   }
}

