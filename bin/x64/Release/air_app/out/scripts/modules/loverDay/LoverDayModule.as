package modules.loverDay
{
   import com.ywxgame.models.manager.LoverDayManager;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class LoverDayModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      public function LoverDayModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         help = new BasicHelp(this.mainPanel);
         help.setHelpTipId(761);
         this.createTitleText(636,504,161,"",763);
         this.createTitleText(146,507,161,"",765,"left",18,16777215,true,5313043);
         tabbar = this.getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
         if(LoverDayManager.getIns().isNewPlayer == false)
         {
            this.hide("btn2");
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",tabbar.tabbarIndex);
      }
   }
}

