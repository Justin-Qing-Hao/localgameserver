package modules.growth.view.hankbook
{
   import flash.display.MovieClip;
   import models.vo.module.HandbookVo;
   import modules.basic.BasicViewNumPageNextPrev;
   import modules.utils.Unify;
   import org.moon.TabBar;
   import org.moon.event.MoonEvent;
   
   public class AHBasView extends BasicViewNumPageNextPrev
   {
      
      protected var vo:HandbookVo;
      
      protected var tabbar:TabBar;
      
      protected var types:Array;
      
      protected var datas:Array;
      
      protected var items:Array = [];
      
      protected var curDatas:Array;
      
      public function AHBasView(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ABItemView = null;
         items = [];
         listNum = 8;
         _loc2_ = 0;
         while(_loc2_ < listNum)
         {
            _loc1_ = new ABItemView(moduleName);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,4,3,9,307,138);
      }
      
      public function seekName(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         curDatas = [];
         if(param1)
         {
            _loc3_ = 0;
            while(_loc3_ < datas.length)
            {
               _loc2_ = datas[_loc3_];
               if(Unify.seekName(param1,_loc2_.name))
               {
                  curDatas.push(_loc2_);
               }
               _loc3_++;
            }
         }
         else
         {
            curDatas = datas;
         }
         setDataNext();
      }
      
      public function setData(param1:HandbookVo) : void
      {
         var _loc6_:int = 0;
         var _loc4_:String = null;
         var _loc2_:MovieClip = null;
         vo = param1;
         var _loc3_:Array = vo.subLabelName.split(";");
         types = vo.partType.split(";");
         var _loc5_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc6_];
            _loc2_ = this.getMovieClip("topBtn");
            _loc2_.addChild(this.createTitleText(0,5,79,_loc4_,0,"center",16));
            this.addChild(_loc2_);
            _loc5_.push(_loc2_);
            _loc6_++;
         }
         Unify.displayRank(_loc5_,_loc5_.length,2,2,311,97);
         tabbar = this.getMcTabBar(_loc5_);
         tabbar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         selectIndex(tabbar.tabbarIndex);
      }
      
      protected function selectIndex(param1:*) : void
      {
      }
      
      protected function setDataNext() : void
      {
         Unify.arraySortByParam(curDatas,"handbookOrder");
         total = curDatas.length;
         total = Math.ceil(total / listNum);
         if(mcPageBar)
         {
            removeMcPageBar();
            mcPageBar = null;
         }
         if(total > 1)
         {
            mcPageBar = createPageBar(545,485,8);
         }
         updateNextPage();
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
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:ABItemView = null;
         Unify.hide(items);
         param1--;
         Unify.hide(items);
         _loc5_ = 0;
         while(_loc5_ < listNum)
         {
            _loc3_ = _loc5_ + param1 * listNum;
            if(_loc3_ < curDatas.length)
            {
               _loc4_ = curDatas[_loc3_];
               _loc2_ = items[_loc5_];
               _loc2_.setData(_loc4_.id);
               _loc2_.visible = true;
            }
            _loc5_++;
         }
      }
   }
}

