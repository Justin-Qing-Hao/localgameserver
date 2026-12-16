package modules.shop
{
   import modules.BasicMediator;
   import modules.shop.model.ShopProxy;
   import modules.shop.view.ShopItemMediator;
   import modules.shop.view.ShopMysteryMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ShopMediator extends BasicMediator
   {
      
      private var proxy:ShopProxy;
      
      private var viewer:ShopModule;
      
      public function ShopMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as ShopModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1.data == 0)
         {
            facade.sendNotification("OPEN_SHOP_ITEM");
         }
         else if(param1.data == 1)
         {
            facade.sendNotification("OPEN_SHOP_MYSTERY");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new ShopProxy("ShopProxy");
         facade.registerProxy(proxy);
         facade.registerMediator(new ShopItemMediator("SHOP_ITEM_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ShopMysteryMediator("SHOP_MYSTERY_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function setInitData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(param1.localData.hasOwnProperty("type"))
         {
            _loc3_ = int(param1.localData.type);
         }
         else
         {
            _loc3_ = int(param1.localData);
         }
         proxy.type = _loc3_;
         facade.sendNotification("OPEN_SHOP_ITEM");
         viewer.setTitle(_loc3_);
         if(param1.localData.hasOwnProperty("index"))
         {
            _loc2_ = int(param1.localData.index);
            facade.sendNotification("UPDATE_INDEX",_loc2_);
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("CLOSE_SHOP" === _loc2_)
         {
            removeMySelf();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_SHOP"];
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("SHOP_ITEM_MEDIATOR");
         facade.removeMediator("SHOP_MYSTERY_MEDIATOR");
      }
   }
}

