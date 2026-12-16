package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class StoveTaskVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var nextTaskId:Number;
      
      public var needLoad:Number;
      
      public var isNoKeep:Number;
      
      public var resetType:Number;
      
      public var label:Number;
      
      public var taskClass:Number;
      
      public var taskType:Number;
      
      public var describe:String;
      
      public var targetId:Number;
      
      public var targetNum:Number;
      
      public var rewardId:Number;
      
      public var order:Number;
      
      public var activityId:Number;
      
      public function StoveTaskVo()
      {
         super();
      }
   }
}

