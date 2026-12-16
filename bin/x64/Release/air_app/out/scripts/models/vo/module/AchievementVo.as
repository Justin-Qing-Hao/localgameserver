package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class AchievementVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var nextTaskId:Number;
      
      public var needLoad:Number;
      
      public var isNoKeep:Number;
      
      public var resetType:Number;
      
      public var label:Number;
      
      public var taskClass:Number;
      
      public var treeLabel:Number;
      
      public var treeType:Number;
      
      public var describe:String;
      
      public var achievementPoints:Number;
      
      public var taskType:Number;
      
      public var targetId:String;
      
      public var targetNum:String;
      
      public var icon:String = "未配置";
      
      public var order:Number = 0;
      
      public var order2:Number = 3999;
      
      public var rewardId:Number;
      
      public var level:Number;
      
      public function AchievementVo()
      {
         super();
      }
   }
}

