package modules.activityAlone.view
{
   import models.vo.module.ActivityCommon;
   
   public class XieBajie extends XieWukong
   {
      
      public function XieBajie()
      {
         super();
      }
      
      override protected function setConfig() : void
      {
         name = "xieBajie";
         dungeonHelperId = 18;
         activeId = ActivityCommon.xieBajie;
      }
   }
}

