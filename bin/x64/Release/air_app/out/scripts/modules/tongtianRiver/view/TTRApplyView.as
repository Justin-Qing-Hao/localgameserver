package modules.tongtianRiver.view
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.display.MovieClip;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   
   public class TTRApplyView extends BasicViewNumPage
   {
      
      protected var items:Array = [];
      
      protected var datas:Array = [];
      
      private var icon:MovieClip;
      
      public function TTRApplyView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("applyPanel");
         super.render();
         this.createItem();
         icon = this.getMc("icon");
         this.update();
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 9;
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
         datas = param1.hire || [];
         createNumPageBar(datas.length,473,453);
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
      
      public function update() : void
      {
         icon.visible = EveryDaySetting.getIns().tongtianHireApply == 1;
         this.getBtn("btn_apply").visible = !icon.visible;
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
      var _loc8_:String = null;
      var _loc13_:Array = String(param1).split(" ");
      var _loc10_:Number = Number(_loc13_[0]);
      var _loc6_:Number = Number(_loc13_[1]);
      var _loc12_:String = _loc13_[2];
      var _loc2_:Number = Number(_loc13_[3]);
      var _loc4_:Number = Number(_loc13_[4]);
      var _loc7_:Number = Number(_loc13_[5]);
      var _loc5_:TongtianRiverEscortTargetVo = Unify.vo(_loc4_,"TongtianRiverEscortTarget") as TongtianRiverEscortTargetVo;
      var _loc9_:TongtianRiverDisasterVo = Unify.vo(_loc6_,"TongtianRiverDisaster") as TongtianRiverDisasterVo;
      var _loc3_:String = DateModelManager.getIns().getFullDateTimeHz(_loc10_);
      var _loc11_:Array = [_loc3_];
      if(_loc6_ == 200)
      {
         _loc8_ = _loc9_.winDescribe;
         _loc11_.push(_loc12_,_loc5_.name);
      }
      else if(_loc7_ == 1)
      {
         _loc8_ = _loc9_.winDescribe;
         _loc11_.push(_loc5_.name,_loc12_);
      }
      else
      {
         _loc8_ = _loc9_.failDescribe;
         _loc11_.push(_loc5_.name,_loc12_);
      }
      _loc8_ = ItemVoManager.getIns().getContentAndReplaces(_loc8_,_loc11_);
      txtName.text = _loc8_;
   }
   
   override public function dispose() : void
   {
      super.dispose();
   }
}
