package modules.abasicGame
{
   import com.ywxgame.models.vo.RankVo;
   import models.GameData;
   import modules.basic.BasicViewNumPageNextPrev;
   import modules.utils.Unify;
   
   public class BasicMinRankView extends BasicViewNumPageNextPrev
   {
      
      protected var items:Array = [];
      
      protected var myItem:BMRankItem;
      
      protected var rankData:Object = {};
      
      public function BasicMinRankView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("rewardPanel");
         super.render();
         this.createItem();
         this.createMyItem();
      }
      
      protected function createMyItem() : void
      {
         myItem = new BMRankItem(this.moduleName);
         myItem.x = 195;
         myItem.y = 79;
         this.addChild(myItem);
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BMRankItem = null;
         listNum = 9;
         _loc2_ = 0;
         while(_loc2_ < listNum)
         {
            _loc1_ = new BMRankItem(this.moduleName);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,265,149);
         Unify.hide(items);
      }
      
      public function setData(param1:Object) : void
      {
         total = param1.maxCount;
         total = Math.ceil(total / listNum);
         rankData[param1.page] = param1.rows;
         if(mcPageBar == null)
         {
            if(total > 1)
            {
               mcPageBar = createPageBar(465,509,7);
            }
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
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:BMRankItem = null;
         var _loc5_:RankVo = null;
         var _loc3_:Array = rankData[param1];
         if(_loc3_)
         {
            param1--;
            Unify.hide(items);
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               _loc4_ = _loc6_ + param1 * listNum;
               _loc2_ = items[_loc6_];
               _loc2_.visible = true;
               _loc5_ = new RankVo();
               _loc5_.buildFromObject(JSON.parse(_loc3_[_loc6_]));
               _loc5_.rank = _loc4_;
               _loc2_.setData(_loc5_);
               _loc6_++;
            }
         }
         else
         {
            this.newDispatchEvent("change",param1);
         }
      }
      
      public function myRank(param1:Object) : void
      {
         var _loc2_:RankVo = new RankVo();
         _loc2_.rank = param1.rank + 1;
         _loc2_.name = Unify.userName;
         _loc2_.score = int(param1.score);
         _loc2_.uid = GameData.uid;
         _loc2_.charId = Unify.player.p1.charId;
         myItem.myRank(_loc2_);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

