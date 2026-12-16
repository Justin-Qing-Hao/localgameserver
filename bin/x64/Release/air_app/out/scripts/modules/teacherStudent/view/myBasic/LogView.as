package modules.teacherStudent.view.myBasic
{
   import com.ywxgame.models.manager.TSManager;
   import modules.utils.Unify;
   
   public class LogView extends BasicView
   {
      
      protected var items:Array = [];
      
      protected var array:Array = [];
      
      public function LogView(param1:int)
      {
         super(param1);
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("logPanel");
         super.render();
         this.initItem();
         this.setData();
      }
      
      protected function initItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         listNum = 8;
         _loc2_ = 0;
         while(_loc2_ < listNum)
         {
            _loc1_ = new Item(moduleName);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.hide(items);
         Unify.displayRank(items,1,0,0,26,148);
      }
      
      override public function update() : void
      {
         this.setData();
      }
      
      private function setData() : void
      {
         array = type == 0 ? TSManager.getIns().myTeacherLogs : TSManager.getIns().myStudentLogs;
         var _loc1_:int = 0;
         while(_loc1_ < array.length)
         {
            if(array[_loc1_] is Array)
            {
               array.splice(_loc1_,1);
            }
            else
            {
               _loc1_++;
            }
         }
         total = array.length;
         total = Math.ceil(total / listNum);
         if(mcPageBar)
         {
            removeMcPageBar();
         }
         if(mcPageBar == null)
         {
            if(total > 1)
            {
               mcPageBar = createPageBar(470,524);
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
         var _loc5_:Object = null;
         var _loc2_:Item = null;
         param1--;
         var _loc3_:Array = array;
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
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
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
   }
}

import com.ywxgame.models.manager.TSManager;
import models.managers.DateModelManager;
import modules.teacherStudent.view.myBasic.BasicItem;
import modules.utils.Unify;
import org.moon.TipsManager;

class Item extends BasicItem
{
   
   public function Item(param1:String)
   {
      super(param1);
   }
   
   override protected function initialization() : void
   {
      mainPanel = this.addMovieClip("logItem");
   }
   
   override protected function initText() : void
   {
      txtName = this.createTextField(12,10,500,25,"left",18);
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc4_:String = null;
      var _loc6_:Array = TSManager.getIns().helpVo.log.split(";");
      var _loc3_:Array = String(param1).split(" ");
      var _loc5_:Number = Number(_loc3_[0]);
      var _loc10_:Number = Number(_loc3_[1]);
      var _loc2_:Number = Number(_loc3_[2]);
      var _loc8_:String = _loc3_[3];
      var _loc9_:String = _loc6_[_loc10_];
      if(_loc3_.length == 4)
      {
         _loc9_ = Unify.getReplaces(_loc9_,[_loc8_]);
      }
      else if(_loc3_.length == 5)
      {
         _loc4_ = _loc3_[4];
         _loc9_ = Unify.getReplaces(_loc9_,[_loc8_,_loc4_]);
      }
      var _loc7_:String = DateModelManager.getIns().getFullDateTimeHz(_loc5_);
      _loc7_ = _loc7_.split("年")[1];
      txtName.htmlText = TipsManager.black(_loc7_) + "  " + TipsManager.common(_loc9_);
   }
}
