package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class LevelBagVo extends VoBasic
   {
      
      public var subType:String;
      
      public var icon:String;
      
      public var id:Number;
      
      public var type:String;
      
      public var count:String;
      
      public var rolePower:Number;
      
      public var order:Number = 0;
      
      public function LevelBagVo()
      {
         super();
      }
   }
}

