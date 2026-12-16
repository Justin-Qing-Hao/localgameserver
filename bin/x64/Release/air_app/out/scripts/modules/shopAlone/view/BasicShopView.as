package modules.shopAlone.view
{
   import flash.events.MouseEvent;
   import modules.shop.view.ShopItem;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class BasicShopView extends ShopItem
   {
      
      public function BasicShopView(param1:String)
      {
         this.name = param1;
         super("shopAlone");
      }
      
      override protected function initialization() : void
      {
         mainPanel = addMovieClipAt(this.name);
         this.addBtnEventByName("btn_close");
         mcBtn = createMcMoreButton("btnBuy",null,null,true);
         this.createMcNumberBar();
         if(mcNumberBar)
         {
            mcNumberBar.newAddEventListener("change",onUpdateNum);
         }
         this.setView();
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc3_:* = null;
         var _loc2_:String = param1.target.name;
         this.newDispatchEvent("event-down",_loc3_,_loc2_);
      }
      
      protected function setView() : void
      {
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc2_:Number = Number(param1.id);
         vo = Unify.vo(_loc2_,"Shop");
      }
      
      public function onUpdateNum(param1:MoonEvent) : void
      {
         this.updateMoney();
      }
      
      protected function updateMoney() : void
      {
      }
      
      override public function dispose() : void
      {
         this.removeBtnEventByName("btn_close");
         super.dispose();
      }
   }
}

