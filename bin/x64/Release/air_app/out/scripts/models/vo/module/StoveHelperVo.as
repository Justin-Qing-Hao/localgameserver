package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class StoveHelperVo extends VoBasic
   {
      
      public var id:Number;
      
      public var stoveLevel:String;
      
      public var inputPropMaxNum:String;
      
      public var openTicket:String;
      
      public var fireCycle:Number;
      
      public var mustTicket:String;
      
      public var grade:String;
      
      public var propId:String;
      
      public var danFangNum:String;
      
      public var fireName:String;
      
      public var url:String;
      
      public var failProp:Number;
      
      public var activityId:Number;
      
      public var isOpenCD:Number = 0;
      
      public function StoveHelperVo()
      {
         super();
      }
   }
}

