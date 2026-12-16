package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class ChapterRoleHelperVo extends VoBasic
   {
      
      public var id:Number;
      
      public var activityId:Number;
      
      public var openSpecialTicket:Number;
      
      public var type:String;
      
      public var subType:String;
      
      public var count:String;
      
      public var energyName:String = "";
      
      public var energyDayNum:Number;
      
      public var energyMaxNum:Number;
      
      public var energyConsume:Number = 100;
      
      public var dungeon:String;
      
      public var dungeonType:String;
      
      public var resetTalentItemId:Number;
      
      public var levelMax:Number;
      
      public var resetSkillItemId:Number = 0;
      
      public var redPromptTalentId:String;
      
      public var redPromptTalentLevel:String;
      
      public var redPromptTalentNum:String;
      
      public function ChapterRoleHelperVo()
      {
         super();
      }
   }
}

