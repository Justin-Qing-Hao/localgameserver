package modules.mall
{
   import models.managers.PlatformManager;
   import modules.BasicMediator;
   import modules.mall.model.MallProxy;
   import modules.mall.utils.MallConst;
   import modules.mall.view.AMallBuyMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MallMediator extends BasicMediator
   {
      
      protected var viewer:MallModule;
      
      public function MallMediator(param1:String = null, param2:Object = null)
      {
         initModuleName();
         super(param1,param2);
         initViewer();
      }
      
      protected function initModuleName() : void
      {
         MallConst.moduleName = "mall";
      }
      
      protected function initViewer() : void
      {
         viewer = viewComponent as MallModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("UPDATE_TAB",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         if(facade.hasProxy("MallProxy") == false)
         {
            facade.registerProxy(new MallProxy());
         }
         facade.registerMediator(new AMallBuyMediator("MALL_BUY_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btn_recharge")
         {
            PlatformManager.getIns().goTopUp();
         }
         else if(param1 == "btnMallYB")
         {
            this.removeMySelf();
            this.onRemove();
            facade.sendNotification("CMD_CREATE_MODULE",null,"mallYuanbao");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_MONEY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("UPDATE_MONEY" === _loc2_)
         {
            viewer.updateMoney();
         }
      }
      
      override public function onRemove() : void
      {
         if(viewer)
         {
            viewer.newRemoveEventListener("event-click",onSendMessage);
            facade.removeMediator("MALL_BUY_MEDIATOR");
            facade.removeProxy("MallProxy");
            viewer = null;
         }
      }
   }
}

