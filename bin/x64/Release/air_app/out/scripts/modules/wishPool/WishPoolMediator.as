package modules.wishPool
{
   import modules.BasicMediator;
   import modules.wishPool.model.WishPoolProxy;
   import modules.wishPool.view.WPUnionMediator;
   import modules.wishPool.view.WPWorldMediator;
   
   public class WishPoolMediator extends BasicMediator
   {
      
      private var viewer:WishPoolModule;
      
      private var proxy:WishPoolProxy;
      
      public function WishPoolMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as WishPoolModule;
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new WishPoolProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new WPWorldMediator("WP_WORLD_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new WPUnionMediator("WP_UNION_MEDIATOR",viewComponent,moduleName));
      }
      
      override public function setInitData(param1:Object) : void
      {
         proxy.getWishData({});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("WishPoolProxy");
         facade.removeMediator("WP_WORLD_MEDIATOR");
         facade.removeMediator("WP_UNION_MEDIATOR");
         proxy = null;
      }
   }
}

