package modules.cardHouse.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.shop.view.ShopItemView;
   import modules.utils.Unify;
   
   public class CHShopView extends ShopItemView
   {
      
      protected var txtProp:TextField;
      
      protected var bgProp:MovieClip;
      
      public function CHShopView()
      {
         super();
      }
      
      override protected function render() : void
      {
         onePageNum = 8;
         shopType = 8;
         super.render();
         mainPanel = addMovieClipAt("shopPanel");
         Unify.displayRank(items,4,-10,1,65,116);
         bgSpirit.x = 48;
         bgSpirit.y = 555;
         bgTicket.x = 212;
         bgTicket.y = 555;
         Unify.show(bgTicket,txtTicket);
         bgProp = addMovieClip("moneyBg",376,555);
         txtProp = createTextField(6,2,131,23,"left",16,6233605);
         bgProp.addChild(txtProp);
      }
      
      protected function onClose(param1:MouseEvent) : void
      {
         this.newDispatchEvent("event-down");
      }
      
      override public function updateMoney() : void
      {
         txtTicket.text = Unify.getMoneyName("fairyMoney") + Unify.fairyMoney;
         txtSpirit.text = Unify.getMoneyName("spirit") + Unify.spirit;
         txtProp.text = getNameAndNumById(101029001);
      }
      
      override public function setData(param1:Object) : void
      {
         datas = param1 as Array;
         createNumPageBar(datas.length,830,556);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

