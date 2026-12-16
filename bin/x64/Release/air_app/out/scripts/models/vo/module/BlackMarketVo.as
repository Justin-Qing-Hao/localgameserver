package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class BlackMarketVo extends VoBasic
   {
      
      public var name:String;
      
      public var sell_count:Number;
      
      public var sell_subType:Number;
      
      public var id:Number;
      
      public var consume_subType:String;
      
      public var consume_type:Number;
      
      public var lable:Number;
      
      public var stallNum:Number;
      
      public var sell_type:Number;
      
      public var consume_count:Number;
      
      public var weight:Number;
      
      public var discount:int;
      
      public function BlackMarketVo()
      {
         super();
      }
   }
}

