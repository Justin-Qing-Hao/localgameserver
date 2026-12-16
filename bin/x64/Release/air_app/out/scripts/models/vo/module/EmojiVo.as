package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class EmojiVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var resourceId:Number;
      
      public var propType:Number;
      
      public var nameType:String;
      
      public var quality:Number;
      
      public var offset:Array;
      
      public var cd:Number;
      
      public var describe:String;
      
      public function EmojiVo()
      {
         super();
      }
   }
}

