package modules.jobRank.view
{
   import com.ywxgame.models.manager.RedPointManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import modules.basic.BasicView;
   import modules.basic.BasicViewNumPageNextPrev;
   import modules.jobRank.model.JobRankProxy;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.sun.McNumberBar;
   
   public class JobNewPlayView extends BasicViewNumPageNextPrev
   {
      
      protected var items:Array = [];
      
      protected var datas:Object = {};
      
      protected var page:int;
      
      protected var type:*;
      
      protected var mcNumberBar:McNumberBar;
      
      protected var txtTip:TextField;
      
      public var newInfo:Object;
      
      public function JobNewPlayView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("newPlayerPanel");
         super.render();
         createMcNumberBar();
         txtTip = this.createtTitleTextMultiline(290,505,450,50,"");
         this.updateTip();
         updateRed();
      }
      
      protected function createMcNumberBar() : void
      {
         var _loc2_:int = JobRankProxy.getRankTotal();
         mcNumberBar = new McNumberBar();
         var _loc3_:TextField = TextManager.createInputTextField(63,4,46,25,"center",18,5380360);
         var _loc1_:MovieClip = mainPanel["numMc"];
         _loc1_.addChild(_loc3_);
         _loc3_.text = "1";
         mcNumberBar.addMcItem(createMcButton("btn_remove",_loc1_),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",_loc1_),"add");
         mcNumberBar.addTextItem(_loc3_);
         mcNumberBar.totalPage = _loc2_;
         mcNumberBar.setCurrentPageAndUpdatePage(_loc2_);
      }
      
      public function get currPage() : int
      {
         var _loc1_:int = 0;
         if(mcNumberBar)
         {
            _loc1_ = mcNumberBar.currentPage;
         }
         else
         {
            _loc1_ = JobRankProxy.getRankTotal();
         }
         return _loc1_ > 0 ? _loc1_ : 1;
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
         Unify.displayRank(items,1,0,0,228,115);
         Unify.hide(items);
      }
      
      public function setTypePage(param1:Object) : void
      {
         type = currPage;
         page = param1.page;
         current = page;
         removeMcPageBar();
         var _loc2_:Array = datas[type] == null ? null : datas[type][page];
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
         type = currPage;
         if(param1.hasOwnProperty("page"))
         {
            page = param1.page;
         }
         if(!datas.hasOwnProperty(type))
         {
            datas[type] = {};
         }
         datas[type]["total"] = param1.maxCount;
         datas[type][page] = param1.rows;
         showList();
      }
      
      protected function showList() : void
      {
         total = datas[type]["total"];
         total = Math.ceil(total / listNum);
         if(mcPageBar)
         {
            if(mcPageBar.totalPage != total)
            {
               mcPageBar.removeFromParent(true);
               mcPageBar = null;
            }
         }
         if(mcPageBar == null)
         {
            if(total > 1)
            {
               mcPageBar = createPageBar(px,py);
            }
         }
         if(btnContainer)
         {
            btnContainer.visible = total > 1;
         }
         updateNextPage();
      }
      
      protected function get px() : Number
      {
         return 350;
      }
      
      protected function get py() : Number
      {
         return 440;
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
         var _loc6_:Array = datas[type][param1];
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
      
      public function findData() : void
      {
         mcPageBar && (mcPageBar.currentPage = 1);
         if(datas[currPage])
         {
            type = currPage;
            showList();
         }
         else
         {
            requestData();
         }
         updateTip();
      }
      
      protected function requestData() : void
      {
         var _loc1_:int = mcPageBar != null ? mcPageBar.currentPage : current;
         this.newDispatchEvent("change",{
            "type":99,
            "page":_loc1_
         });
      }
      
      public function updateRed() : void
      {
         var _loc1_:SimpleButton = this.getBtn("btnReward");
         if(mainPanel.red)
         {
            mainPanel.removeChild(mainPanel.red);
            mainPanel.red = null;
         }
         if(RedPointManager.jobRank)
         {
            mainPanel.red = Unify.redSprite2;
            mainPanel.addChild(mainPanel.red);
            mainPanel.red.x = _loc1_.x + 10;
            mainPanel.red.y = _loc1_.y + 10;
         }
      }
      
      public function updateTip() : void
      {
         var _loc1_:Number = DateModelManager.getIns().addDay(CommonConfig.newPlayerCreate,7 * (currPage - 1));
         var _loc5_:Number = DateModelManager.getIns().addDay(_loc1_,6);
         var _loc3_:String = DateModelManager.getIns().getFullDateTime(_loc1_);
         var _loc4_:String = DateModelManager.getIns().getFullDateTime(_loc5_);
         var _loc2_:int = int(newInfo.diffDay);
         txtTip.htmlText = TextManager.align(Unify.tip(1171,[_loc3_,_loc4_,_loc2_ > 0 ? _loc2_ : 0]));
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

