package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class NoticeVo extends VoBasic
   {
      
      public var id:int;
      
      public var title:String;
      
      public var content:String;
      
      public var url:String;
      
      public var ver:String;
      
      public function NoticeVo()
      {
         super();
      }
   }
}

