package modules.rechargeThank2
{
   import modules.BasicMediator;
   import modules.rechargeThank2.model.RechargeThankProxy;
   import modules.rechargeThank2.view.RTCosLogRetMediator;
   import modules.rechargeThank2.view.RTRecRewMediator;
   import modules.rechargeThank2.view.RTShopMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RechargeThank2Mediator extends BasicMediator
   {
      
      private var viewer:RechargeThank2Module;
      
      public function RechargeThank2Mediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as RechargeThank2Module;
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
               facade.sendNotification("OPEN_SHOP");
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         if(param1.localData == "shop")
         {
            viewer.setTabbar(2);
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new RechargeThankProxy());
         facade.registerMediator(new RTRecRewMediator("RT_SHOP_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new RTShopMediator("RT_REC_REW_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new RTCosLogRetMediator("RT_COS_RET_MEDIATOR",viewComponent,moduleName));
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
         facade.removeMediator("RT_COS_RET_MEDIATOR");
      }
   }
}

