package modules.arena.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.arena.view.item.ItemRank;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.sun.McNumberBar;
   
   public class ArenaRankView extends BasicViewNumPage
   {
      
      protected var items:Array = [];
      
      protected var mcNumberBar:McNumberBar;
      
      protected var data:Object = {};
      
      public var totalPage:int = 999;
      
      public function ArenaRankView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("rankPanel");
         super.render();
         createItem();
         createMcNumberBar();
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemRank = null;
         onePageNum = 8;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new ItemRank(this,this.moduleName);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,251,192);
         Unify.hide(items);
      }
      
      protected function createMcNumberBar() : void
      {
         mcNumberBar = new McNumberBar();
         var _loc2_:TextField = TextManager.createInputTextField(63,3,46,25,"center",18,16777215);
         var _loc1_:MovieClip = mainPanel["numMc"];
         _loc1_.addChild(_loc2_);
         _loc2_.text = "1";
         mcNumberBar.addMcItem(createMcButton("btn_remove",_loc1_),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",_loc1_),"add");
         mcNumberBar.addTextItem(_loc2_);
         mcNumberBar.totalPage = totalPage;
         mcNumberBar.setCurrentPageAndUpdatePage(totalPage);
      }
      
      public function checkData() : void
      {
         if(data == null)
         {
            data = {};
            this.newDispatchEvent("event-click",0);
         }
      }
      
      public function removeData() : void
      {
         data = null;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:int = int(param1.page);
         var _loc2_:int = int(param1.max);
         if(data[currentPage] == null)
         {
            data[currentPage] = {};
         }
         data[currentPage][_loc3_] = param1.rows;
         if(_loc3_ == 0)
         {
            createNumPageBar(_loc2_,590,515);
         }
         updateItem();
      }
      
      protected function updateItem() : void
      {
         var _loc3_:int = 0;
         var _loc2_:ItemRank = null;
         var _loc1_:Array = data[currentPage][recordPage];
         Unify.hide(items);
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = items[_loc3_];
            if(_loc3_ < _loc1_.length)
            {
               _loc2_.visible = true;
               _loc2_.setData(_loc1_[_loc3_]);
            }
            _loc3_++;
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         if(data[currentPage] && data[currentPage][param1])
         {
            updateItem();
         }
         else
         {
            this.newDispatchEvent("event-click",param1);
         }
      }
      
      public function get currentPage() : int
      {
         return mcNumberBar.currentPage;
      }
      
      override public function dispose() : void
      {
         data = null;
         super.dispose();
      }
   }
}

