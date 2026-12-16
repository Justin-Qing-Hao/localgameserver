package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class GreetCardLevelVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var type:String;
      
      public var subType:String;
      
      public var count:String;
      
      public var targetItemId:Number;
      
      public var describe:String;
      
      public var nextId:Number;
      
      public function GreetCardLevelVo()
      {
         super();
      }
   }
}

