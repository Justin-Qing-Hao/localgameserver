package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class WishCommonVo extends VoBasic
   {
      
      public var randomSeed:Number;
      
      public var wishTime:String;
      
      public var wishMax:Number;
      
      public var random:Number;
      
      public var id:Number;
      
      public var rollTime:Number = 6;
      
      public var maxLevel:Number = 10;
      
      public function WishCommonVo()
      {
         super();
      }
   }
}

