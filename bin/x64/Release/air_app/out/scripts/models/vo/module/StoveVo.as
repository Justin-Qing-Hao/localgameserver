package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class StoveVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var grade:String;
      
      public var stoveLevel:Number;
      
      public var fireLevel:String;
      
      public var propNum:String;
      
      public var describe:String;
      
      public var successProp:Number;
      
      public var iconId:String;
      
      public function StoveVo()
      {
         super();
      }
   }
}

