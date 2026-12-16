package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class GreetCardVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var text:String;
      
      public var buffSceneId:String;
      
      public var describe:String;
      
      public var activityId:Number;
      
      public function GreetCardVo()
      {
         super();
      }
   }
}

