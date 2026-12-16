package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class OpenTimeVo extends VoBasic
   {
      
      public var id:Number;
      
      public var isOpen:Number;
      
      public var type:Number;
      
      public var weekDay:Number;
      
      public var time:String;
      
      public var noTime:String;
      
      public var describe:String;
      
      public function OpenTimeVo()
      {
         super();
      }
   }
}

