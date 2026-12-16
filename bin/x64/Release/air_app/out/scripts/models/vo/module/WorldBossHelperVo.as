package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class WorldBossHelperVo extends VoBasic
   {
      
      public var challengeTicket:Number;
      
      public var roomPeople:Number;
      
      public var id:Number;
      
      public var challengeNumDaily:Number;
      
      public var challengeNumMax:Number;
      
      public var continuousTime:Number;
      
      public var roomStatus:Vector.<Number>;
      
      public var roomStatusName:Vector.<String>;
      
      public var roomNum:Number;
      
      public var describe:String;
      
      public function WorldBossHelperVo()
      {
         super();
      }
   }
}

