package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class WorldBossVo extends VoBasic
   {
      
      public var dungeonId:Number;
      
      public var showItem:Array;
      
      public var resurrectionTime:Number;
      
      public var id:Number;
      
      public var order:Number;
      
      public var damage:Number;
      
      public var power:Number;
      
      public var bossLevel:Number;
      
      public var bossName:String;
      
      public var iconName2:String;
      
      public var iconName1:String;
      
      public var describe:String;
      
      public function WorldBossVo()
      {
         super();
      }
   }
}

