package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class PvpRewardVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var integral:Number;
      
      public var gradeLevel:Number;
      
      public var type:String;
      
      public var subType:Number;
      
      public var count:Number;
      
      public var icon:String;
      
      public var order:int = 0;
      
      public var winNum:Number;
      
      public var isOpen:int = 1;
      
      public function PvpRewardVo()
      {
         super();
      }
   }
}

