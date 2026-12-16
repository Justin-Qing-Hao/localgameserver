package modules.jobRank.view
{
   import modules.basic.BasicView;
   import modules.basic.BasicViewNumPageNextPrev;
   import modules.jobRank.model.JobRankProxy;
   import modules.utils.Unify;
   
   public class JobRankListView extends BasicViewNumPageNextPrev
   {
      
      protected var items:Array = [];
      
      protected var datas:Object = {};
      
      protected var page:int;
      
      protected var type:*;
      
      protected var index:int = 0;
      
      public function JobRankListView()
      {
         super();
      }
      
      override protected function render() : void
      {
      }
      
      override protected function initialization() : void
      {
         createItem();
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RankItem = null;
         listNum = 8;
         _loc2_ = 0;
         while(_loc2_ < listNum)
         {
            _loc1_ = new RankItem(this,"jobRank");
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,296,150);
         Unify.hide(items);
      }
      
      public function setTypePage(param1:Object) : void
      {
         type = param1.type;
         page = param1.page;
         current = page;
         removeMcPageBar();
         var _loc2_:Array = datas[indexType] == null ? null : datas[indexType][page];
         if(_loc2_)
         {
            showList();
            JobRankProxy.setRankData({"rows":_loc2_});
         }
         else
         {
            requestData();
         }
      }
      
      public function setData(param1:Object) : void
      {
         if(param1.hasOwnProperty("type"))
         {
            type = param1.type;
         }
         if(param1.hasOwnProperty("page"))
         {
            page = param1.page;
         }
         if(!datas.hasOwnProperty(indexType))
         {
            datas[indexType] = {};
         }
         datas[indexType]["total"] = param1.maxCount;
         datas[indexType][page] = param1.rows;
         showList();
      }
      
      protected function showList() : void
      {
         total = datas[indexType]["total"];
         total = Math.ceil(total / listNum);
         if(mcPageBar == null)
         {
            if(total > 1)
            {
               mcPageBar = createPageBar(px,py,pageNum);
            }
         }
         updateNextPage();
      }
      
      protected function get px() : Number
      {
         return 540;
      }
      
      protected function get py() : Number
      {
         return 474;
      }
      
      override protected function updateNextPage() : void
      {
         if(mcPageBar)
         {
            current = mcPageBar.currentPage;
            super.updateNextPage();
         }
         updateViewer(current);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:RankItem = null;
         Unify.hide(items);
         var _loc6_:Array = datas[indexType][param1];
         var _loc2_:int = param1 - 1;
         if(_loc6_)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc6_.length)
            {
               _loc4_ = _loc5_ + _loc2_ * listNum;
               _loc3_ = items[_loc5_];
               _loc3_.visible = true;
               _loc3_.setData(_loc6_[_loc5_]);
               _loc5_++;
            }
         }
         else
         {
            requestData();
         }
      }
      
      protected function requestData() : void
      {
         var _loc1_:int = mcPageBar != null ? mcPageBar.currentPage : current;
         this.newDispatchEvent("change",{
            "type":type,
            "page":_loc1_,
            "index":index
         });
      }
      
      public function get indexType() : String
      {
         return index + "-" + type;
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BasicView = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
         }
         datas = null;
         super.dispose();
      }
   }
}

