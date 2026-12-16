package modules.midAutumn.view
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.shop.view.ShopItemView;
   import modules.utils.Unify;
   
   public class MidShopView extends ShopItemView
   {
      
      public function MidShopView()
      {
         super();
      }
      
      override protected function render() : void
      {
         super.render();
         mainPanel = addMovieClipAt("shopPanel");
         getBtn("btn_close").addEventListener("click",onClose);
         Unify.displayRank(items,3,6,8,165,155);
         bgSpirit.x = 773;
         var _loc1_:TextField = createTextField(702,561,236,25,"right",16,0);
         _loc1_.text = ItemVoManager.getIns().getTipsContentById(257);
      }
      
      protected function onClose(param1:MouseEvent) : void
      {
         this.newDispatchEvent("event-down");
      }
      
      override public function setData(param1:Object) : void
      {
         datas = param1 as Array;
         createNumPageBar(datas.length,533,519);
      }
      
      override public function dispose() : void
      {
         if(mainPanel)
         {
            getBtn("btn_close").removeEventListener("click",onClose);
         }
         super.dispose();
      }
   }
}

