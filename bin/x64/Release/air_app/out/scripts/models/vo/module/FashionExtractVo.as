package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class FashionExtractVo extends VoBasic
   {
      
      public var id:Number;
      
      public var extractLevMax:Number;
      
      public var extractLev:Array;
      
      public var extractExp:Array;
      
      public var basicAtt:Array;
      
      public var suitAtt:Array;
      
      public var describe:String;
      
      public var joinItem:Array;
      
      public function FashionExtractVo()
      {
         super();
      }
   }
}

