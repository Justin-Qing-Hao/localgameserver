package modules.union.view.utils
{
   import com.ywxgame.models.manager.UnionManager;
   import modules.basic.BasicViewNumPageNextPrev;
   import modules.utils.Unify;
   
   public class UnionWhLog extends BasicViewNumPageNextPrev
   {
      
      protected var items:Array;
      
      protected var datas:Array;
      
      public function UnionWhLog(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         listNum = 9;
         items = [];
         _loc2_ = 0;
         while(_loc2_ < listNum)
         {
            _loc1_ = new Item();
            items.push(_loc1_);
            this.addChild(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,153,98);
      }
      
      override protected function render() : void
      {
         this.mainPanel = this.addMovieClipAt("whLog");
      }
      
      public function update() : void
      {
         datas = UnionManager.getIns().getWhLogList();
         this.showList();
      }
      
      private function showList() : void
      {
         total = datas.length;
         total = Math.ceil(total / listNum);
         if(mcPageBar)
         {
            removeMcPageBar();
         }
         if(mcPageBar == null)
         {
            if(total > 1)
            {
               mcPageBar = createPageBar(490,502);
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
         var _loc5_:String = null;
         var _loc2_:Item = null;
         param1--;
         var _loc3_:Array = datas;
         Unify.hide(items);
         _loc6_ = 0;
         while(_loc6_ < listNum)
         {
            _loc4_ = _loc6_ + param1 * listNum;
            _loc5_ = _loc3_[_loc4_];
            if(_loc4_ < _loc3_.length)
            {
               _loc2_ = items[_loc6_];
               _loc2_.visible = true;
               _loc2_.setData(_loc5_);
            }
            _loc6_++;
         }
      }
   }
}

import flash.display.Sprite;
import flash.text.TextField;
import models.managers.DateModelManager;
import models.vo.module.ItemVoManager;
import models.vo.module.UnionWarehouseVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import org.moon.basic.BasicUI;

class Item extends BasicView
{
   
   private var txt:TextField;
   
   public function Item()
   {
      super();
      var _loc1_:Sprite = BasicUI.getRect(44,44,0,0,0,0);
      this.addChild(_loc1_);
      txt = this.createTextField(15,10,527,23,"left");
   }
   
   public function setData(param1:String) : void
   {
      var _loc9_:int = 0;
      var _loc12_:String = null;
      var _loc11_:String = null;
      var _loc4_:Array = param1.split(" ");
      var _loc10_:Number = Number(_loc4_[0]);
      var _loc5_:int = int(_loc4_[1]);
      var _loc2_:String = Unify.getSimpleString(_loc4_[3]);
      _loc2_ = _loc2_.replace("num","");
      var _loc8_:Number = Number(_loc4_[4]);
      var _loc13_:Number = Number(_loc4_[5]);
      var _loc6_:String = ItemVoManager.getIns().getPropName(_loc8_);
      var _loc3_:String = DateModelManager.getIns().getFullDateTimeHz(_loc10_);
      var _loc7_:UnionWarehouseVo = Unify.vo(_loc8_,"UnionWarehouse");
      if(_loc5_ == 7)
      {
         _loc12_ = ItemVoManager.getIns().getPropName(_loc7_.itemId);
         txt.text = Unify.tip(824,[_loc3_,_loc2_,_loc13_,_loc6_,_loc7_.sell_count * _loc13_,_loc12_]);
      }
      else if(_loc5_ == 8)
      {
         txt.text = Unify.tip(825,[_loc3_,_loc2_,_loc13_,_loc6_]);
      }
      else if(_loc5_ == 9)
      {
         _loc11_ = String(_loc4_[4]).split("#").join(",");
         txt.text = Unify.tip(1113,[_loc3_,_loc2_,_loc11_]);
      }
   }
}
