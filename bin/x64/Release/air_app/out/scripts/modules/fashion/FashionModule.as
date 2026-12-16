package modules.fashion
{
   import modules.BasicModule;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class FashionModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      public function FashionModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         tabbar = getMcTabBar(["btn1","btn2","btn3","btn4"]);
         tabbar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",param1.data);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

