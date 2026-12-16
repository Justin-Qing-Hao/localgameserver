package modules.backpack
{
   import modules.BasicMediator;
   import modules.backpack.model.BackpackProxy;
   import modules.backpack.view.BagMediator;
   import modules.backpack.view.BatchMediator;
   import modules.backpack.view.BodyMediator;
   import modules.backpack.view.RenewMediator;
   import modules.backpack.view.SelectPropBoxMediator;
   import modules.backpack.view.SelectUserMediator;
   
   public class BackpackMediator extends BasicMediator
   {
      
      private var viewer:BackpackModule;
      
      public function BackpackMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as BackpackModule;
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new BackpackProxy());
         facade.registerMediator(new BodyMediator("BODY_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new BagMediator("BAG_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SelectUserMediator("SELECT_USER_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new RenewMediator("RENEW_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new BatchMediator("BAG_BATCH_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SelectPropBoxMediator("SELECT_PROP_BOX_MEDIATOR",viewComponent,moduleName));
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         setTwoHead();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("BAG_MEDIATOR");
         facade.removeMediator("BODY_MEDIATOR");
         facade.removeMediator("SELECT_USER_MEDIATOR");
         facade.removeMediator("RENEW_MEDIATOR");
         facade.removeMediator("BAG_BATCH_MEDIATOR");
         facade.removeMediator("SELECT_PROP_BOX_MEDIATOR");
         super.onRemove();
      }
   }
}

