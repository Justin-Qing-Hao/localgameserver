package modules.activityAlone.view
{
   import models.vo.module.ActivityCommon;
   
   public class XieShaseng extends XieWukong
   {
      
      public function XieShaseng()
      {
         super();
      }
      
      override protected function setConfig() : void
      {
         name = "xieShaseng";
         dungeonHelperId = 19;
         activeId = ActivityCommon.xieShaseng;
      }
   }
}

