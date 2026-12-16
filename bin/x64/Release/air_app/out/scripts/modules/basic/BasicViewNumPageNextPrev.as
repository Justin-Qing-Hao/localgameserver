package modules.basic
{
   import flash.display.Sprite;
   import flash.text.TextField;
   import modules.utils.MaterialManager;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McPageBar;
   
   public class BasicViewNumPageNextPrev extends BasicView
   {
      
      protected var listNum:int = 10;
      
      protected var buttons:Vector.<McButton> = new Vector.<McButton>();
      
      protected const PAGE_NUM:int = 9;
      
      protected var pageNum:int = 9;
      
      protected var half:int = Math.ceil(pageNum / 2);
      
      protected var current:int = 1;
      
      protected var total:int = 5;
      
      protected var mcPageBar:McPageBar;
      
      protected var mcNNPP:McPageBar;
      
      protected var btnContainer:Sprite = new Sprite();
      
      public var textColor:uint = 6233605;
      
      public function BasicViewNumPageNextPrev()
      {
         this.addChild(btnContainer);
         super();
      }
      
      protected function createPageBar(param1:int, param2:int, param3:int = -1) : McPageBar
      {
         var _loc11_:int = 0;
         var _loc5_:McButton = null;
         var _loc7_:TextField = null;
         if(param3 == -1)
         {
            pageNum = 9;
         }
         else
         {
            pageNum = param3;
            half = Math.ceil(pageNum / 2);
         }
         removeMcPageBar();
         var _loc8_:McPageBar = new McPageBar();
         var _loc4_:McButton = new McButton();
         _loc4_.buttonmc = MaterialManager.getIns().getMovieClip("btn_prev");
         var _loc12_:McButton = new McButton();
         _loc12_.buttonmc = MaterialManager.getIns().getMovieClip("btn_next");
         _loc8_.addMcItem(_loc4_,"remove");
         _loc8_.addMcItem(_loc12_,"add");
         btnContainer.addChild(_loc4_.buttonmc);
         btnContainer.addChild(_loc12_.buttonmc);
         _loc4_.buttonmc.y = _loc12_.buttonmc.y = param2;
         _loc8_.totalPage = total;
         _loc8_.reset();
         _loc8_.newAddEventListener("nextPage",onNextPage);
         _loc8_.newAddEventListener("prevPage",onNextPage);
         mcNNPP = new McPageBar();
         var _loc6_:McButton = new McButton();
         _loc6_.buttonmc = MaterialManager.getIns().getMovieClip("btn_prev_prev");
         var _loc9_:McButton = new McButton();
         _loc9_.buttonmc = MaterialManager.getIns().getMovieClip("btn_next_next");
         mcNNPP.addMcItem(_loc6_,"remove");
         mcNNPP.addMcItem(_loc9_,"add");
         btnContainer.addChild(_loc6_.buttonmc);
         btnContainer.addChild(_loc9_.buttonmc);
         _loc6_.buttonmc.y = _loc9_.buttonmc.y = param2;
         mcNNPP.totalPage = Math.ceil(total / pageNum);
         mcNNPP.reset();
         mcNNPP.newAddEventListener("nextPage",onNextPageHandler);
         mcNNPP.newAddEventListener("prevPage",onNextPageHandler);
         if(total <= pageNum)
         {
            _loc4_.buttonmc.visible = false;
            _loc12_.buttonmc.visible = false;
            _loc6_.buttonmc.visible = false;
            _loc9_.buttonmc.visible = false;
            pageNum = total;
         }
         var _loc10_:Number = param1 - 40 * pageNum / 2;
         _loc11_ = 0;
         while(_loc11_ < pageNum)
         {
            _loc5_ = new McButton();
            _loc5_.buttonmc = MaterialManager.getIns().getMovieClip("btn_page_bg");
            _loc5_.isButtonModel = true;
            _loc5_.addEvent();
            _loc5_.newAddEventListener("event-down",onNextPage2);
            btnContainer.addChild(_loc5_.buttonmc);
            _loc7_ = TextManager.createTextField(0,2,42,20,"center",16,textColor);
            _loc7_.name = "label";
            _loc5_.buttonmc.addChild(_loc7_);
            _loc5_.buttonmc.x = _loc10_ + (_loc5_.buttonmc.width + 1) * _loc11_;
            _loc5_.buttonmc.y = param2 + 4;
            buttons.push(_loc5_);
            _loc11_++;
         }
         _loc4_.buttonmc.x = _loc10_ - _loc4_.buttonmc.width;
         _loc12_.buttonmc.x = _loc5_.buttonmc.x + _loc5_.buttonmc.width;
         _loc6_.buttonmc.x = _loc4_.buttonmc.x - _loc4_.buttonmc.width;
         _loc9_.buttonmc.x = _loc12_.buttonmc.x + _loc12_.buttonmc.width;
         onNextPage();
         return _loc8_;
      }
      
      protected function onNextPage(param1:MoonEvent = null) : void
      {
         if(param1 != null)
         {
            current = int(param1.data);
         }
         else
         {
            current = 1;
         }
         updateNextPage();
      }
      
      protected function onNextPageHandler(param1:MoonEvent) : void
      {
         var _loc2_:int = int(param1.data);
         current = _loc2_ * pageNum;
         var _loc3_:int = current - (pageNum - 1);
         if(_loc2_ == 1)
         {
            _loc3_ = _loc2_;
         }
         else if(_loc2_ == mcNNPP.totalPage)
         {
            _loc3_ = mcPageBar.totalPage;
         }
         mcPageBar.currentPage = _loc3_;
         updateNextPage();
      }
      
      protected function updateMcNNPPHandler() : void
      {
         mcNNPP.currentPage = (mcPageBar.currentPage + (pageNum - 1)) / pageNum;
      }
      
      protected function onNextPage2(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         var _loc3_:TextField = _loc2_.buttonmc.getChildByName("label") as TextField;
         current = int(_loc3_.text);
         mcPageBar.currentPage = current;
         updateNextPage();
      }
      
      protected function updateNextPage() : void
      {
         var _loc4_:int = 0;
         var _loc1_:McButton = null;
         var _loc2_:TextField = null;
         var _loc3_:int = 0;
         updateMcNNPPHandler();
         _loc4_ = 0;
         while(_loc4_ < pageNum)
         {
            _loc1_ = buttons[_loc4_];
            _loc2_ = _loc1_.buttonmc.getChildByName("label") as TextField;
            if(current <= half)
            {
               _loc2_.text = String(_loc4_ + 1);
            }
            else if(current > total - half)
            {
               _loc2_.text = String(total - pageNum + _loc4_ + 1);
            }
            else
            {
               _loc2_.text = String(current - half + _loc4_ + 1);
            }
            _loc1_.isButtonModel = true;
            _loc1_.removeEvent();
            _loc1_.addEvent();
            _loc1_.buttonmc.gotoAndStop(1);
            _loc4_++;
         }
         if(current <= half)
         {
            _loc1_ = buttons[current - 1];
         }
         else if(current > total - half)
         {
            _loc3_ = pageNum - (total - current) - 1;
            if(_loc3_ >= buttons.length)
            {
               _loc3_ = buttons.length - 1;
            }
            _loc1_ = buttons[_loc3_];
         }
         else
         {
            _loc1_ = buttons[half - 1];
         }
         _loc1_.isButtonModel = false;
         _loc1_.removeEvent();
         _loc1_.buttonmc.gotoAndStop(3);
      }
      
      protected function updateViewer(param1:int) : void
      {
      }
      
      protected function removeMcPageBar() : void
      {
         var _loc2_:int = 0;
         var _loc1_:McButton = null;
         if(mcPageBar)
         {
            mcPageBar.newRemoveEventListener("nextPage",onNextPage);
            mcPageBar.newRemoveEventListener("prevPage",onNextPage);
            mcPageBar.removeFromParent(true);
            mcPageBar = null;
         }
         if(mcNNPP)
         {
            mcNNPP.newRemoveEventListener("nextPage",onNextPageHandler);
            mcNNPP.newRemoveEventListener("prevPage",onNextPageHandler);
            mcNNPP.removeFromParent(true);
            mcNNPP = null;
         }
         _loc2_ = 0;
         while(_loc2_ < buttons.length)
         {
            _loc1_ = buttons[_loc2_];
            _loc1_.removeEvent();
            _loc1_.newRemoveEventListener("event-down",onNextPage2);
            if(_loc1_.buttonmc)
            {
               _loc1_.buttonmc.parent.removeChild(_loc1_.buttonmc);
            }
            _loc1_.dispose();
            _loc1_ = null;
            _loc2_++;
         }
         buttons.length = 0;
      }
      
      protected function getArrayIndex(param1:int, param2:int) : int
      {
         return param1 + param2 * listNum;
      }
      
      public function updateCurrPage(param1:int) : void
      {
         mcPageBar.currentPage = param1;
         updateNextPage();
      }
      
      override public function dispose() : void
      {
         if(buttons)
         {
            removeMcPageBar();
            buttons = null;
         }
         super.dispose();
      }
   }
}

