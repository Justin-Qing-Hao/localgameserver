package modules.shopMore
{
   import models.vo.module.ShopMoreVo;
   import modules.BasicMediator;
   import modules.shop.model.ShopProxy;
   import modules.shop.view.ShopItemMediator;
   import modules.shopMore.view.SMoreMediator;
   import org.moon.event.MoonEvent;
   
   public class ShopMoreMediator extends BasicMediator
   {
      
      private var viewer:ShopMoreModule;
      
      private var proxy:ShopProxy;
      
      public function ShopMoreMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as ShopMoreModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:ShopMoreVo = param1.data as ShopMoreVo;
         if(_loc2_.type == 1 || _loc2_.shopType == 24)
         {
            proxy.type = _loc2_.shopType;
            facade.sendNotification("OPEN_SHOP_ITEM");
         }
         else
         {
            facade.sendNotification("OPEN_SHOP_MORE");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new ShopProxy("ShopProxy");
         facade.registerProxy(proxy);
         facade.registerMediator(new ShopItemMediator("SHOP_ITEM_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SMoreMediator("SHOP_MORE_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("ShopProxy");
         facade.removeMediator("SHOP_MORE_MEDIATOR");
         facade.removeMediator("SHOP_ITEM_MEDIATOR");
      }
   }
}

