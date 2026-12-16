package modules.double11Dog
{
   import modules.BasicModule;
   import modules.double11Dog.model.D11DProxy;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class Double11DogModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var tipEvent:TipEvent;
      
      public function Double11DogModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         this.checkTime();
         tipEvent = new TipEvent(mainPanel);
         tipEvent.addDisplayEvent("btn_help",520);
      }
      
      private function checkTime() : void
      {
         if(D11DProxy.isGetRewardTime)
         {
            Unify.hide(mainPanel["btn1"],mainPanel["btn2"]);
            this.newDispatchEvent("over");
         }
         else
         {
            tabbar = this.getMcTabBar(["btn1","btn2"]);
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }
      
      override public function setInitData(param1:Object) : void
      {
         if(D11DProxy.isGetRewardTime)
         {
            this.newDispatchEvent("over");
         }
         else
         {
            tabbar.tabbarIndex = int(param1.localData);
         }
      }
      
      override public function dispose() : void
      {
         if(tabbar)
         {
            tabbar.dispose();
            tabbar = null;
            tipEvent.dispose();
            tipEvent = null;
         }
         super.dispose();
      }
   }
}

