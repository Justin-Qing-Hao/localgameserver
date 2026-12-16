package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class TitleOpenVo extends VoBasic
   {
      
      public var openCount:int;
      
      public var describe:String;
      
      public var openSubType:int;
      
      public var openType:String;
      
      public var series:int;
      
      public var id:int;
      
      public var order:int;
      
      public var originalId:int;
      
      public var nextTitleId:int = -1;
      
      public var name:String;
      
      public var isDoublePlayer:int;
      
      public function TitleOpenVo()
      {
         super();
      }
   }
}

