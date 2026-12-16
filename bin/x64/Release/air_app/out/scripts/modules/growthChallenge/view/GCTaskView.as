package modules.growthChallenge.view
{
   import com.ywxgame.models.manager.GrowthManager;
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class GCTaskView extends BasicView
   {
      
      private var tabbar:McTabBar;
      
      public function GCTaskView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("TaskView");
         tabbar = this.getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
         super.render();
         this.updateRedPoint();
      }
      
      public function updateRedPoint() : void
      {
         mainPanel["btn1"].redPoint.visible = GrowthManager.getIns().red_3_1 == 1;
         mainPanel["btn2"].redPoint.visible = GrowthManager.getIns().red_3_2 == 1;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

