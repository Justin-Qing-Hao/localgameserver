package modules.fashion
{
   import modules.BasicMediator;
   import modules.fashion.controller.ItemTranspondFashionCmd;
   import modules.fashion.model.FashionProxy;
   import modules.fashion.view.FashionBagMediator;
   import modules.fashion.view.FashionBaoZhuMediator;
   import modules.fashion.view.FashionBatchMediator;
   import modules.fashion.view.FashionBodyMediator;
   import modules.fashion.view.FashionCompoundMediator;
   import modules.fashion.view.FashionExtendsMediator;
   import modules.fashion.view.FashionResolveMediator;
   import org.moon.event.MoonEvent;
   
   public class FashionMediator extends BasicMediator
   {
      
      private var viewer:FashionModule;
      
      public function FashionMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as FashionModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         FashionProxy.openType = int(param1.data);
         if(param1.data == 0)
         {
            facade.sendNotification("OPEN_F_COMPOUND_MEDIATOR");
         }
         else if(param1.data == 1)
         {
            facade.sendNotification("OPEN_F_EXTENDS_MEDIATOR");
         }
         else if(param1.data == 2)
         {
            facade.sendNotification("OPEN_F_RESOLVE_MEDIATOR");
         }
         else if(param1.data == 3)
         {
            facade.sendNotification("OPEN_F_BAOZHU_MEDIATOR");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new FashionProxy());
         facade.registerMediator(new FashionBagMediator("F_BAG_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new FashionBodyMediator("F_BODY_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new FashionExtendsMediator("F_EXTENDS_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new FashionCompoundMediator("F_COMPOUND_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new FashionResolveMediator("F_RESOLVE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new FashionBatchMediator("F_BATCH_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new FashionBaoZhuMediator("F_BAOZHU_MEDIATOR",viewComponent,moduleName));
         facade.registerCommand("CMD_ITEM_TRANSPOND",ItemTranspondFashionCmd);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         super.buttonHandler(param1);
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         setTwoHead();
         if(param1.localData)
         {
            facade.sendNotification("OPEN_MODULE_PARAM",param1.localData);
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("F_BAG_MEDIATOR");
         facade.removeMediator("F_BODY_MEDIATOR");
         facade.removeMediator("F_EXTENDS_MEDIATOR");
         facade.removeMediator("F_COMPOUND_MEDIATOR");
         facade.removeMediator("F_RESOLVE_MEDIATOR");
         facade.removeMediator("F_BATCH_MEDIATOR");
         facade.removeMediator("F_BAOZHU_MEDIATOR");
      }
   }
}

