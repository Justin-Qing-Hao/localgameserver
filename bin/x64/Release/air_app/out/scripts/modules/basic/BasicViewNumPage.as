package modules.basic
{
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class BasicViewNumPage extends BasicView
   {
      
      protected var onePageNum:int = 8;
      
      protected var numPagebar:McTabBar;
      
      protected var recordPage:int = 0;
      
      protected var total:int = 0;
      
      public function BasicViewNumPage()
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
         this.total = param1;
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
      
      protected function getArrayIndex(param1:int) : int
      {
         return param1 + onePageNum * recordPage;
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         if(numPagebar)
         {
            recordPage = numPagebar.tabbarIndex;
         }
         else if(param1)
         {
            recordPage = int(param1.data) - 1;
         }
         updateViewer(recordPage);
      }
      
      protected function updateViewer(param1:int) : void
      {
      }
      
      public function setCurrPage(param1:int) : void
      {
         if(numPagebar != null)
         {
            numPagebar.tabbarIndex = Math.max(0,Math.min(total - 1,param1));
         }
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

