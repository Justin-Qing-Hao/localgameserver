package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class MallVo extends VoBasic
   {
      
      public var id:int;
      
      public var order:int;
      
      public var recommendOrder:int;
      
      public var name:String;
      
      public var tabType:int;
      
      public var label:int;
      
      public var recommend:int;
      
      public var sell_type:String;
      
      public var sell_subType:String;
      
      public var sell_count:String;
      
      public var consume_type:String;
      
      public var consume_subType:String;
      
      public var consume_count:String;
      
      public var discount:int;
      
      public var originalPrice:int;
      
      public var vip:int;
      
      public var usefulLife:int;
      
      public var shelfTime:String;
      
      public var underTime:String;
      
      public var mallType:int;
      
      public var dayPurchaseMaxNum:int;
      
      public var purchaseMaxNum:int;
      
      public var weekPurchaseMaxNum:int;
      
      public var showLevel:int;
      
      public var visibleAfterDungeonId:int;
      
      public var hideAfterDungeonId:int;
      
      public var roleConditions:int;
      
      public var type_name:String;
      
      public var type_value:String;
      
      public var song_type:String;
      
      public var song_subType:String;
      
      public var song_count:String;
      
      public function MallVo()
      {
         super();
      }
   }
}

