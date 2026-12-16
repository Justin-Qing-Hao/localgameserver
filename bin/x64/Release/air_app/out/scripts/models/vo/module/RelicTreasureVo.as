package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class RelicTreasureVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var prevId:Number;
      
      public var nextId:String;
      
      public var icon:Number;
      
      public var type:String;
      
      public var subType:Number;
      
      public var count:Number;
      
      public var eventId:String;
      
      public var receiveNum:Number;
      
      public var describe:String;
      
      public function RelicTreasureVo()
      {
         super();
      }
   }
}

