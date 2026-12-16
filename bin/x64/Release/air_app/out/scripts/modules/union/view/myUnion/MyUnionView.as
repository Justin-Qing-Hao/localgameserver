package modules.union.view.myUnion
{
   import com.ywxgame.models.manager.UnionManager;
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class MyUnionView extends BasicView
   {
      
      private var tabbar:McTabBar;
      
      public function MyUnionView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("myUnion");
         super.render();
         tabbar = getMcTabBar(["btn_1","btn_2","btn_3","btn_4"]);
         this.visible = false;
      }
      
      public function setData() : void
      {
         this.visible = true;
         tabbar.tabbarIndex = 0;
         if(UnionManager.getIns().myUnionInfo.job > 1)
         {
            mainPanel["btn_4"].visible = false;
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",tabbar.tabbarIndex);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

