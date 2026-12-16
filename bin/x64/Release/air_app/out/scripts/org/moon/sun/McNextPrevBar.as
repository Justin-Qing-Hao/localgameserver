package org.moon.sun
{
   import flash.display.MovieClip;
   import modules.utils.MaterialManager;
   import org.moon.basic.BasicContent;
   import org.moon.event.MoonEvent;
   
   public class McNextPrevBar extends BasicContent
   {
      
      protected var current:int = 1;
      
      protected var total:int = 5;
      
      protected var mcPageBar:McPageBar;
      
      public function McNextPrevBar()
      {
         super();
      }
      
      public function setCurrent(param1:int) : void
      {
         current = param1 > 0 ? param1 : 1;
         if(mcPageBar)
         {
            mcPageBar.currentPage = current;
         }
      }
      
      public function setTotal(param1:int) : void
      {
         total = param1 > 0 ? param1 : 1;
         if(mcPageBar)
         {
            mcPageBar.totalPage = total;
         }
      }
      
      protected function removeMcPageBar() : void
      {
         if(mcPageBar)
         {
            mcPageBar.newRemoveEventListener("nextPage",onNextPage);
            mcPageBar.newRemoveEventListener("prevPage",onNextPage);
            mcPageBar.removeFromParent(true);
            mcPageBar = null;
         }
      }
      
      public function createMcPageBar(param1:MovieClip, param2:MovieClip) : void
      {
         var _loc4_:McPageBar = new McPageBar();
         var _loc3_:McButton = new McButton();
         _loc3_.buttonmc = param1;
         var _loc5_:McButton = new McButton();
         _loc5_.buttonmc = param2;
         _loc4_.addMcItem(_loc3_,"remove");
         _loc4_.addMcItem(_loc5_,"add");
         _loc4_.totalPage = total;
         _loc4_.reset();
         _loc4_.newAddEventListener("nextPage",onNextPage);
         _loc4_.newAddEventListener("prevPage",onNextPage);
         mcPageBar = _loc4_;
      }
      
      public function createPageBar(param1:int, param2:int, param3:Number = 100) : void
      {
         removeMcPageBar();
         var _loc5_:McPageBar = new McPageBar();
         var _loc4_:McButton = new McButton();
         _loc4_.buttonmc = MaterialManager.getIns().getMovieClip("btn_prev");
         var _loc6_:McButton = new McButton();
         _loc6_.buttonmc = MaterialManager.getIns().getMovieClip("btn_next");
         _loc5_.addMcItem(_loc4_,"remove");
         _loc5_.addMcItem(_loc6_,"add");
         this.addChild(_loc4_.buttonmc);
         this.addChild(_loc6_.buttonmc);
         _loc4_.buttonmc.y = _loc6_.buttonmc.y = param2;
         _loc4_.buttonmc.x = _loc6_.buttonmc.x = param1;
         _loc6_.buttonmc.x += param3;
         _loc5_.totalPage = total;
         _loc5_.reset();
         _loc5_.newAddEventListener("nextPage",onNextPage);
         _loc5_.newAddEventListener("prevPage",onNextPage);
         mcPageBar = _loc5_;
      }
      
      protected function onNextPage(param1:MoonEvent) : void
      {
         if(param1 != null)
         {
            current = int(param1.data);
         }
         else
         {
            current = 1;
         }
         mcPageBar.currentPage = current;
         mcPageBar.update();
         updateNextPage();
      }
      
      protected function updateNextPage() : void
      {
         this.newDispatchEvent("change",current);
      }
      
      public function setCurrentPaget(param1:int) : void
      {
         current = param1;
         mcPageBar.currentPage = current;
         updateNextPage();
      }
      
      public function getCurrentPaget() : int
      {
         return current;
      }
      
      override public function dispose() : void
      {
         removeMcPageBar();
      }
   }
}

