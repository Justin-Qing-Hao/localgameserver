package modules.basic
{
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class BasicViewModule extends BasicView
   {
      
      protected var onePageNum:int = 8;
      
      protected var numPagebar:McTabBar;
      
      protected var recordPage:int = 0;
      
      public function BasicViewModule()
      {
         super();
      }
      
      protected function createNumPageBar(param1:int, param2:int, param3:int) : void
      {
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
         var _loc4_:int = Math.ceil(param1 / onePageNum);
         recordPage = 0;
         if(_loc4_ >= 2)
         {
            numPagebar = getNumMcTabBar(param2,param3,_loc4_);
            numPagebar.tabbarIndex = 0;
         }
         else
         {
            onNumTabBarHandler(null);
         }
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         if(numPagebar)
         {
            recordPage = numPagebar.tabbarIndex;
         }
         updateViewer(recordPage);
      }
      
      protected function updateViewer(param1:int) : void
      {
      }
      
      override public function dispose() : void
      {
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
         super.dispose();
      }
   }
}

