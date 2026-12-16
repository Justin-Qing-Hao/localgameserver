package models.vo
{
   import com.wdcgame.utils.VoBasic;
   
   public class DungeonTowerConfigVO extends VoBasic
   {
      
      public var id:int;
      
      public var dungeonID:Number;
      
      public var dungeonCorrection:Number;
      
      public var level:int;
      
      public var countdown:int;
      
      public var mode:String;
      
      public function DungeonTowerConfigVO()
      {
         super();
      }
   }
}

