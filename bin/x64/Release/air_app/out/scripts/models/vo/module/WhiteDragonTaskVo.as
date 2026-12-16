package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class WhiteDragonTaskVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var nextTaskId:Number;
      
      public var needLoad:Number;
      
      public var isNoKeep:Number;
      
      public var resetType:Number;
      
      public var tabLabel:Number;
      
      public var label:Number;
      
      public var taskClass:Number;
      
      public var taskType:Number;
      
      public var describe:String;
      
      public var targetId:String;
      
      public var targetNum:String;
      
      public var rewardId:Number;
      
      public var openModule:String;
      
      public var openModuleParam:String;
      
      public var iconId:String;
      
      public var level:Number;
      
      public var dungeonId:Number;
      
      public var order:Number;
      
      public var showPreTaskId:Number;
      
      public var activityId:Number;
      
      public var roleConditions:Number;
      
      public function WhiteDragonTaskVo()
      {
         super();
      }
   }
}

