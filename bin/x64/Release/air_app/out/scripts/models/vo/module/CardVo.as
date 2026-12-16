package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class CardVo extends VoBasic
   {
      
      public var resourcesId:Number;
      
      public var nextCardId:Number;
      
      public var cardType:Number;
      
      public var skillIds:String;
      
      public var consume_count:String;
      
      public var originalCardId:Number;
      
      public var battleNum:Number;
      
      public var name:String;
      
      public var id:Number;
      
      public var token:Number;
      
      public var quality:Number;
      
      public var consume_type:String;
      
      public var level:Number;
      
      public var relateMonsteId:Number;
      
      public var consume_subType:String;
      
      public var order:Number;
      
      public var isShow:Number;
      
      public var describe:String = "暂无配置";
      
      public function CardVo()
      {
         super();
      }
   }
}

