package modules.nineTower
{
   import com.ywxgame.models.manager.FunctionOpenManager;
   import flash.display.MovieClip;
   import localfix.LocalDailyUI;
   import modules.BasicSweepModule;
   import modules.basic.BasicHelp;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class NineTowerModule extends BasicSweepModule
   {
      
      private var tabbar:McTabBar;
      
      private var bg:MovieClip;
      
      public function NineTowerModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         bg = this.getMc("bg");
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(759);
         tabbar = this.getMcTabBar(["btn1","btn2","btn3"]);
         tabbar.tabbarIndex = 0;
         this.getMc("btn2").visible = FunctionOpenManager.getIns().isOpenById(74);
         this.getMc("btn3").visible = FunctionOpenManager.getIns().isOpenById(106);
         LocalDailyUI.decorateNative(this,"nineTower");
      }
      
      public function get content() : MovieClip
      {
         return this.mainPanel["content"];
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }
   }
}

