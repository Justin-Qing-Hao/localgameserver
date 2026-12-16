package modules.newPlayerTask.view
{
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicViewNumPage;
   import modules.newPlayerTask.model.NewPlayerTaskProxy;
   import modules.shop.model.ShopProxy;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   
   public class NPShopView extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      private var datas:Array;
      
      private var txtTip:TextField;
      
      private var txtMoney:TextField;
      
      private var proxy:ShopProxy = new ShopProxy();
      
      public function NPShopView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("shopPanel");
         super.render();
         this.txtTip = TextManager.createTextMultiline(260,130,373,47,16,0);
         this.addChild(this.txtTip);
         this.txtMoney = this.createTextField(279,513,140,25,"left",18);
         onePageNum = 6;
         this.createItem();
         this.initData();
         this.updateMoney();
         this.updateText();
      }
      
      private function updateText() : void
      {
         var _loc1_:String = NewPlayerTaskProxy.getOverTime();
         txtTip.text = ItemVoManager.getIns().getTipReplaces(430,[_loc1_]);
      }
      
      private function initData() : void
      {
         proxy.type = 17;
         if(NewPlayerTaskProxy.dataType)
         {
            proxy.type = 46;
         }
         this.datas = proxy.data;
         this.total = this.datas.length;
         this.createNumPageBar(total,727,511);
         proxy.onRemove();
         proxy = null;
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,2,5,5,268,193);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc4_);
            if(_loc3_ < total)
            {
               _loc2_ = items[_loc4_];
               _loc2_.visible = true;
               _loc2_.setData(this.datas[_loc3_]);
            }
            _loc4_++;
         }
      }
      
      protected function updateMoney() : void
      {
         this.txtMoney.text = "点券：" + Unify.ticket;
      }
      
      public function update() : void
      {
         this.updateMoney();
         this.updateViewer(recordPage);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.ShopMallManager;
import flash.display.MovieClip;
import models.vo.module.MallVo;
import models.vo.module.ShopVo;
import modules.mall.utils.MallConst;
import modules.mall.view.BuyItem;

class Item extends BuyItem
{
   
   public function Item(param1:String)
   {
      MallConst.moduleName = param1;
      timeBg = new MovieClip();
      super();
   }
   
   public function setData(param1:Object) : void
   {
      MallConst.moduleName = "mall";
      var _loc3_:ShopVo = param1 as ShopVo;
      var _loc2_:MallVo = new MallVo();
      _loc2_.mallType = 1;
      _loc2_.buildFromObject(_loc3_.cloneToObject());
      this.setBuyData(_loc2_);
   }
   
   public function checkShopLimit() : void
   {
      shopLabel.visible = true;
      if(ShopMallManager.getIns().isLimit(vo))
      {
         shopLabel.gotoAndStop(4);
      }
      else
      {
         shopLabel.gotoAndStop(10);
      }
   }
}
