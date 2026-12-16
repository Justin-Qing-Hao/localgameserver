package modules.treeKing
{
   import localfix.LocalDailyUI;
   import modules.BasicSweepModule;
   import modules.basic.BasicHelp;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class TreeKingModule extends BasicSweepModule
   {
      
      private var tabbar:McTabBar;
      
      public function TreeKingModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(928);
         tabbar = this.getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
         LocalDailyUI.decorateNative(this,"treeKing");
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.getMc("bg").gotoAndStop(tabbar.tabbarIndex + 1);
         this.newDispatchEvent("change",tabbar.tabbarIndex);
         help.visible = tabbar.tabbarIndex == 1;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

