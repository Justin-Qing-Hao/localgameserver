package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class TaskVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var taskClass:int;
      
      public var label:int;
      
      public var taskType:int;
      
      public var isReset:int;
      
      public var isRepeat:int;
      
      public var level:int;
      
      public var preTaskId:int;
      
      public var nextTaskId:int;
      
      public var targetId:String;
      
      public var targetNum:String;
      
      public var dungeonId:int;
      
      public var perDungeonId:int;
      
      public var describe:String;
      
      public var targetDescribe:String;
      
      public var rewardId:int;
      
      public var wantedTaskType:int = 1;
      
      public var icon:String;
      
      public var dungeonLevel:int;
      
      public var taskStatus:int;
      
      public var specialTarget:String;
      
      public var showTargetDungeon:String;
      
      public var activityId:int;
      
      public var openModule:String;
      
      public var order:int = 0;
      
      public function TaskVo()
      {
         super();
      }
      
      public function cloneTaskVo() : TaskVo
      {
         var _loc2_:TaskVo = new TaskVo();
         var _loc1_:Object = this.cloneToObject();
         _loc2_.buildFromObject(_loc1_);
         return _loc2_;
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
      }
   }
}

