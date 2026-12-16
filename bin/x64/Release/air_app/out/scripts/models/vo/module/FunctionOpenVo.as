package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class FunctionOpenVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var content:String;
      
      public var level:int;
      
      public var dungeonId:*;
      
      public var hideAfterDungeonId:int;
      
      public var taskId:int;
      
      public var activityId:int;
      
      public var roleConditions:Number;
      
      public function FunctionOpenVo()
      {
         super();
      }
   }
}

