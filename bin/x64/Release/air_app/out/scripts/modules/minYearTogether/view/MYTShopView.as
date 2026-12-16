package modules.minYearTogether.view
{
   import flash.text.TextField;
   import modules.basic.BasicViewNumPage;
   import modules.shop.model.ShopProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class MYTShopView extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      private var datas:Array = [];
      
      private var txtMoney:TextField;
      
      private var proxy:ShopProxy;
      
      public function MYTShopView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("shopPanel");
         super.render();
         txtMoney = this.createTextField(253,452,124,23,"left");
         this.createTitleText(670,455,100,Unify.tip(1211));
         proxy = new ShopProxy();
         proxy.type = 43;
         datas = proxy.data;
         this.createItem();
         this.createNumPageBar(datas.length,530,452);
         this.updateMoney();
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
         Unify.displayRank(items,3,-12,6,249,92);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.buy(param1.data);
      }
      
      public function update() : void
      {
         updateMoney();
         this.updateViewer(recordPage);
      }
      
      public function updateMoney() : void
      {
         txtMoney.text = Unify.getMoneyName("ticket") + Unify.ticket;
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
               _loc2_.setData(datas[_loc3_]);
               _loc2_.visible = true;
            }
            _loc4_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import modules.shop.view.ShopItem;
import org.moon.TextManager;

class Item extends ShopItem
{
   
   public function Item(param1:String)
   {
      super(param1,43);
   }
   
   override protected function initNext() : void
   {
      tipType = "mall";
      propMessage.x = propMessage.y = 9;
      txtName.x = 70;
      txtName.y = 10;
      txtPrice.x = 70;
      TextManager.setFontSize(txtName,14);
      TextManager.setFontSize(txtPrice,14);
   }
}
