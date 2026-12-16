package modules.cardHouse
{
   import modules.BasicModule;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class CardHouseModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      public function CardHouseModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         this.tabbar = getMcTabBar(["btn1","btn2","btn3","btn4","btn5"]);
         this.tabbar.tabbarIndex = 0;
      }
      
      override public function setInitData(param1:Object) : void
      {
         if(!isNaN(param1.localData))
         {
            this.tabbar.tabbarIndex = param1.localData;
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",this.tabbar.tabbarIndex);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

