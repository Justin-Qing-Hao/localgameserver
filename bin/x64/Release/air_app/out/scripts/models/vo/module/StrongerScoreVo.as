package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   import modules.changeStrong.utils.CSExpManager;
   
   public class StrongerScoreVo extends VoBasic
   {
      
      public var parameter:Number;
      
      public var isGrade:Number;
      
      public var series:Number;
      
      public var scoreMax:Number;
      
      public var id:Number;
      
      public var score:Number;
      
      public var name:String;
      
      public var levels:Array;
      
      public function StrongerScoreVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         levels = CSExpManager.getIns().calcLevels(scoreMax);
      }
   }
}

