package modules.activityAlone.view
{
   import models.vo.module.ActivityCommon;
   
   public class XieTangSeng extends XieWukong
   {
      
      public function XieTangSeng()
      {
         super();
      }
      
      override protected function setConfig() : void
      {
         name = "xieTangSeng";
         dungeonHelperId = 15;
         activeId = ActivityCommon.xieTangSeng;
      }
   }
}

