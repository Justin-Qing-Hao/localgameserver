package modules.midAutumn.view
{
   import modules.basic.BasicViewNumPageNextPrev;
   import modules.utils.Unify;
   
   public class MidRecordView extends BasicViewNumPageNextPrev
   {
      
      private var items:Array;
      
      private var contents:Array;
      
      public function MidRecordView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         listNum = 10;
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("midRecord");
         super.render();
         createItem();
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         items = [];
         _loc2_ = 0;
         while(_loc2_ < listNum)
         {
            _loc1_ = new Item(this.moduleName);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,1,137,128);
      }
      
      public function update(param1:Object) : void
      {
         contents = param1.content;
         showList();
      }
      
      private function showList() : void
      {
         total = contents.length;
         total = Math.ceil(total / listNum);
         if(mcPageBar)
         {
            removeMcPageBar();
         }
         if(mcPageBar == null)
         {
            if(total > 1)
            {
               mcPageBar = createPageBar(470,454);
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
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Item = null;
         Unify.hide(items);
         param1--;
         var _loc3_:Array = contents;
         Unify.hide(items);
         _loc5_ = 0;
         while(_loc5_ < listNum)
         {
            _loc4_ = getArrayIndex(_loc5_,param1);
            if(_loc4_ < _loc3_.length)
            {
               _loc2_ = items[_loc5_];
               _loc2_.visible = true;
               _loc2_.setData(_loc3_[_loc4_]);
            }
            _loc5_++;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < listNum)
            {
               _loc1_ = items[_loc2_];
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.manager.RecordUserManager;
import flash.text.TextField;
import models.managers.DateModelManager;
import models.vo.module.ItemVoManager;
import modules.basic.BasicView;
import modules.utils.Unify;
import org.moon.TipsManager;

class Item extends BasicView implements IData
{
   
   private var txtContent:TextField;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      addMovieClip("recordItem");
      txtContent = createTextField(21,3,630,25,"left",18);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:Array = String(param1).split(" ");
      var _loc5_:String = RecordUserManager.getIns().useName;
      var _loc3_:String = DateModelManager.getIns().getFullDatetime(_loc2_[0]);
      var _loc4_:String = ItemVoManager.getIns().getConfigVoById(_loc2_[2],"MidAutumnPoints").describe2;
      txtContent.htmlText = _loc3_ + "  " + TipsManager.black(Unify.getSimpleString(_loc5_,8)) + "  " + _loc4_;
   }
}
