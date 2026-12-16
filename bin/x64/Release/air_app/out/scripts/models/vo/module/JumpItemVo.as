package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class JumpItemVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var parameter:Number;
      
      public var basisDistance:Number;
      
      public var probability:Number;
      
      public var showAfterMeter:Number;
      
      public var speed:Number;
      
      public var type:Number;
      
      public var crowProbability:Number;
      
      public function JumpItemVo()
      {
         super();
      }
   }
}

