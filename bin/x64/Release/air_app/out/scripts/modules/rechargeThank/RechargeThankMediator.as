package modules.rechargeThank
{
   import modules.BasicMediator;
   import modules.rechargeThank.model.RechargeThankProxy;
   import modules.rechargeThank.view.RTCosRetMediator;
   import modules.rechargeThank.view.RTLogRecMediator;
   import modules.rechargeThank.view.RTRecRewMediator;
   import modules.rechargeThank.view.RTShopMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RechargeThankMediator extends BasicMediator
   {
      
      private var viewer:RechargeThankModule;
      
      public function RechargeThankMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as RechargeThankModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         switch(param1.data)
         {
            case 0:
               facade.sendNotification("OPEN_REC_REW");
               break;
            case 1:
               facade.sendNotification("OPEN_COS_RET");
               break;
            case 2:
               facade.sendNotification("OPEN_LOG_REW");
               break;
            case 3:
               facade.sendNotification("OPEN_SHOP");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new RechargeThankProxy());
         facade.registerMediator(new RTRecRewMediator("RT_SHOP_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new RTShopMediator("RT_REC_REW_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new RTLogRecMediator("RT_LOG_REW_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new RTCosRetMediator("RT_COS_RET_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("CMD_GIVE_ITEM");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("CMD_GIVE_ITEM" === _loc2_)
         {
            if(viewer.parent)
            {
               viewer.update();
            }
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("RechargeThankProxy");
         facade.removeMediator("RT_SHOP_MEDIATOR");
         facade.removeMediator("RT_REC_REW_MEDIATOR");
         facade.removeMediator("RT_LOG_REW_MEDIATOR");
         facade.removeMediator("RT_COS_RET_MEDIATOR");
      }
   }
}

