package modules.double11
{
   import localfix.LocalDouble11UI;
   import modules.BasicMediator;
   import modules.double11.model.Double11Proxy;
   import modules.double11.view.Double11DiscountMediator;
   import modules.double11.view.Double11LimitMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class Double11Mediator extends BasicMediator
   {
      
      private var viewer:Double11Module;
      
      public function Double11Mediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as Double11Module;
         viewer.newAddEventListener("change",onSendMessage);
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         Unify.goTopUp();
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_ITEM");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_ITEM" === _loc2_)
         {
            viewer.updateMoney();
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1.data == 0)
         {
            facade.sendNotification("OPEN_DOUBLE_DISCOUNT");
         }
         else
         {
            facade.sendNotification("OPEN_DOUBLE_LIMIT");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new Double11Proxy("MidAutumnProxy"));
         if(!LocalDouble11UI.isLocal())
         {
            facade.registerMediator(new Double11LimitMediator("DOUBLE_LIMIT_MEDIATOR",viewComponent,moduleName));
         }
         facade.registerMediator(new Double11DiscountMediator("DOUBLE_DISCOUNT_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("DOUBLE_LIMIT_MEDIATOR");
         facade.removeMediator("DOUBLE_DISCOUNT_MEDIATOR");
      }
   }
}

