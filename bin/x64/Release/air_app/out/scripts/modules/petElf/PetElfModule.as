package modules.petElf
{
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class PetElfModule extends BasicModule
   {
      
      protected var tabbar:McTabBar;
      
      public function PetElfModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         tabbar = this.getMcTabBar(["btn1","btn2","btn3","btn4"]);
         tabbar.tabbarIndex = 0;
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(993);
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

