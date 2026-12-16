package modules.growth
{
   import flash.display.MovieClip;
   import modules.BasicModule;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class GrowthModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      public function GrowthModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         createTabBar();
      }
      
      override public function setInitData(param1:Object) : void
      {
         var _loc2_:int = int(param1.localData);
         tabbar.tabbarIndex = _loc2_;
      }
      
      private function createTabBar() : void
      {
         var _loc3_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc2_:Array = [];
         _loc3_ = 1;
         while(_loc3_ < 10)
         {
            _loc1_ = mainPanel["btn" + _loc3_];
            if(_loc1_)
            {
               _loc2_.push(_loc1_.name);
            }
            _loc3_++;
         }
         tabbar = getMcTabBar(_loc2_);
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

