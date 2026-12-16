package modules.tongtianRiver.view
{
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   
   public class TTRLogView extends BasicViewNumPage
   {
      
      protected var items:Array = [];
      
      protected var datas:Array = [];
      
      public function TTRLogView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("logPanel");
         super.render();
         this.createItem();
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 10;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this,this.moduleName);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,136,88);
         Unify.hide(items);
      }
      
      override protected function setInitDataUpdate(param1:Object) : void
      {
         datas = param1.logs || [];
         createNumPageBar(datas.length,527,495);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc4_ = _loc5_ + param1 * onePageNum;
            if(_loc4_ < datas.length)
            {
               _loc3_ = datas[_loc4_];
               _loc2_ = items[_loc5_];
               _loc2_.visible = true;
               _loc2_.setData(_loc3_);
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
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.dispose();
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
         }
         super.dispose();
      }
   }
}

import flash.display.Sprite;
import models.managers.DateModelManager;
import models.vo.module.ItemVoManager;
import models.vo.module.TongtianRiverDisasterVo;
import models.vo.module.TongtianRiverEscortTargetVo;
import modules.basic.BasicListItem;
import modules.utils.Unify;

class Item extends BasicListItem
{
   
   public function Item(param1:Sprite, param2:String)
   {
      super(param1,0,0,param2);
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("logItem");
      txtName = createTextField(14,8,700,25,"left");
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc9_:String = null;
      var _loc18_:Array = String(param1).split(" ");
      var _loc13_:Number = Number(_loc18_[0]);
      var _loc11_:Number = Number(_loc18_[1]);
      var _loc7_:Number = Number(_loc18_[2]);
      var _loc5_:Number = Number(_loc18_[3]);
      var _loc2_:Number = Number(_loc18_[4]);
      var _loc16_:String = _loc18_[5];
      var _loc8_:Number = Number(_loc18_[6]);
      var _loc3_:Number = Number(_loc18_[7]);
      var _loc12_:Number = Number(_loc18_[8] || 0);
      var _loc17_:Number = 0;
      var _loc6_:TongtianRiverEscortTargetVo = Unify.vo(_loc5_,"TongtianRiverEscortTarget") as TongtianRiverEscortTargetVo;
      var _loc10_:TongtianRiverDisasterVo = Unify.vo(_loc7_,"TongtianRiverDisaster") as TongtianRiverDisasterVo;
      var _loc4_:String = DateModelManager.getIns().getFullDateTimeHz(_loc13_);
      var _loc14_:Array = [_loc4_];
      _loc17_ = Math.ceil(_loc6_.moneyNum * _loc3_);
      _loc17_ = _loc17_ + Math.ceil(_loc17_ * _loc12_);
      var _loc15_:String = "未获得道具";
      if(_loc6_.propName != "")
      {
         _loc15_ = _loc6_.propName + "x" + Math.ceil(_loc6_.propNum * _loc3_);
      }
      if(_loc7_ == 1)
      {
         if(_loc11_ == 0)
         {
            if(_loc8_ == 1)
            {
               _loc9_ = _loc10_.winDescribe;
               _loc14_.push(_loc16_);
            }
            else
            {
               _loc9_ = _loc10_.failDescribe;
               _loc14_.push(_loc16_,_loc17_,_loc15_);
            }
         }
         else if(_loc11_ == 1)
         {
            if(_loc8_ == 1)
            {
               _loc9_ = _loc10_.winDescribe1;
               _loc14_.push(_loc16_,_loc17_,_loc15_);
            }
            else
            {
               _loc9_ = _loc10_.failDescribe1;
               _loc14_.push(_loc16_);
            }
         }
      }
      else if(_loc7_ == 100)
      {
         _loc9_ = _loc10_.winDescribe;
         _loc14_.push(_loc6_.name,_loc17_,_loc15_);
      }
      else if(_loc8_ == 1)
      {
         _loc9_ = _loc10_.winDescribe;
      }
      else
      {
         _loc9_ = _loc10_.failDescribe;
         _loc14_.push(_loc17_,_loc15_);
      }
      _loc9_ = ItemVoManager.getIns().getContentAndReplaces(_loc9_,_loc14_);
      txtName.text = _loc9_;
   }
   
   override public function dispose() : void
   {
      super.dispose();
   }
}
