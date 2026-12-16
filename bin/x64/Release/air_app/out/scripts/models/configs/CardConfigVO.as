package models.configs
{
   import com.wdcgame.utils.VoBasic;
   
   public class CardConfigVO extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var type:int;
      
      public var token:int;
      
      public var battleNum:int;
      
      public var level:int;
      
      public var cardType:int;
      
      public var skillids:Array;
      
      public var relateMonsteId:Number;
      
      public var originalCardId:Number;
      
      public var nextCardId:Number;
      
      public var resourcesId:Number;
      
      public var consume_type:Number;
      
      public var consume_subType:Number;
      
      public var consume_count:int;
      
      public function CardConfigVO()
      {
         super();
      }
   }
}

