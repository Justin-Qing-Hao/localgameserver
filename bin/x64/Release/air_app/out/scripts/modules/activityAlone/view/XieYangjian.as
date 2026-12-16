package modules.activityAlone.view
{
   import models.vo.module.ActivityCommon;
   
   public class XieYangjian extends XieWukong
   {
      
      public function XieYangjian()
      {
         super();
      }
      
      override protected function setConfig() : void
      {
         name = "xieYangjian";
         dungeonHelperId = 17;
         activeId = ActivityCommon.xieYangjian;
      }
   }
}

