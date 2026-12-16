package modules.abasicGame
{
   import com.wdcgame.utils.VoBasic;
   
   public class BMItemVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var probability:Number;
      
      public var showAfterMeter:Number;
      
      public var hideAfterMeter:Number;
      
      public var speed:Number;
      
      public var score:Number;
      
      public var hitIsDie:Number;
      
      public var hitIsDestroy:Number;
      
      public function BMItemVo()
      {
         super();
      }
   }
}

