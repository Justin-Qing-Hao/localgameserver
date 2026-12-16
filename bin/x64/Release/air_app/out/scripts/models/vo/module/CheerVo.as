package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class CheerVo extends VoBasic
   {
      
      public var id:Number;
      
      public var eventType:Number;
      
      public var name:String;
      
      public var npc:String;
      
      public var rewardId:String;
      
      public var describe:String;
      
      public var icon:String;
      
      public function CheerVo()
      {
         super();
      }
   }
}

