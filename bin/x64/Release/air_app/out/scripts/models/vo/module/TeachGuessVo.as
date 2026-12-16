package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class TeachGuessVo extends VoBasic
   {
      
      public var id:Number;
      
      public var question:String;
      
      public var answer:Vector.<String>;
      
      public function TeachGuessVo()
      {
         super();
      }
   }
}

