package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class ComposeLevelVo extends VoBasic
   {
      
      public var id:Number;
      
      public var exp:Number;
      
      public var name:String;
      
      public var specialRate:Number;
      
      public var succRate:Number;
      
      public var describe:String;
      
      public var vipSuccRate:String;
      
      public var vipSpecialRate:String;
      
      public function ComposeLevelVo()
      {
         super();
      }
   }
}

