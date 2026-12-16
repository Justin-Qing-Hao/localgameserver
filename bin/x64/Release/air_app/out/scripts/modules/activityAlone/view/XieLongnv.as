package modules.activityAlone.view
{
   import models.vo.module.ActivityCommon;
   
   public class XieLongnv extends XieWukong
   {
      
      public function XieLongnv()
      {
         super();
      }
      
      override protected function setConfig() : void
      {
         name = "xieLongnv";
         dungeonHelperId = 16;
         activeId = ActivityCommon.xieLongnv;
      }
   }
}

