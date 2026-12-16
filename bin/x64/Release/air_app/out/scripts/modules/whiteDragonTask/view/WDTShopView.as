package modules.whiteDragonTask.view
{
   import com.ywxgame.models.manager.ShopMallManager;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.ShopVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import modules.whiteDragonTask.model.WDTProxy;
   import org.moon.event.MoonEvent;
   
   public class WDTShopView extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      private var currDatas:Array = [];
      
      private var txtMoney:TextField;
      
      public function WDTShopView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("shopPanel");
         super.render();
         createData();
         createItem();
         createNumPageBar(currDatas.length,460,494);
         txtMoney = this.createTextField(82,495,154,25,"left",18);
         this.update();
      }
      
      private function createData() : void
      {
         var _loc6_:int = 0;
         var _loc5_:ShopVo = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:Array = [];
         var _loc2_:Array = WDTProxy.help.shopId.split(";");
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc5_ = Unify.vo(_loc2_[_loc6_],"Shop");
            if(_loc5_.type == 40)
            {
               if(_loc5_.shelfTime == "-1" || DateModelManager.getIns().isTimeWithin(_loc5_.shelfTime,_loc5_.underTime))
               {
                  currDatas.push(_loc5_);
               }
            }
            _loc6_++;
         }
         _loc4_ = 0;
         while(_loc4_ < currDatas.length)
         {
            _loc5_ = currDatas[_loc4_];
            if(ShopMallManager.getIns().isLimit(_loc5_))
            {
               _loc3_ = ShopMallManager.getIns().getLimitCount(_loc5_);
               if(_loc3_ <= 0)
               {
                  _loc5_.order = 10000 + _loc4_;
               }
            }
            _loc4_++;
         }
         Unify.arraySortByParam(currDatas,"order");
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 9;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,3,21,9,73,124);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc2_:Item = null;
         var _loc5_:ShopVo = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = _loc4_ + param1 * onePageNum;
            if(_loc3_ < currDatas.length)
            {
               _loc5_ = currDatas[_loc3_];
               _loc2_ = items[_loc4_];
               _loc2_.visible = true;
               _loc2_.setData(_loc5_);
            }
            _loc4_++;
         }
      }
      
      public function update() : void
      {
         txtMoney.text = Unify.ticketNum;
         this.updateViewer(recordPage);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import modules.shop.view.ShopItem;

class Item extends ShopItem
{
   
   public function Item(param1:String)
   {
      super(param1,40);
   }
}
