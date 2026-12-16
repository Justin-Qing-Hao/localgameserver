package modules.freeMaze.model
{
   import com.wdcgame.utils.VoBasic;
   
   public class FMBuffVo extends VoBasic
   {
      
      public var life:String = "1;-1";
      
      public var speed:String = "1.5;6";
      
      public var armor:String = "0.7;6";
      
      public var time:String = "-1;10";
      
      public var jump:String = "5;6";
      
      public function FMBuffVo()
      {
         super();
      }
   }
}

