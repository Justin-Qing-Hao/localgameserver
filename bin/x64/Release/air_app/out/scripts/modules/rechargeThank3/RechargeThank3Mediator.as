package modules.rechargeThank3
{
   import modules.BasicMediator;
   import modules.rechargeThank.model.RechargeThankProxy;
   import modules.rechargeThank3.view.RTGiftMediator;
   import modules.rechargeThank3.view.RTMidAutumnMediator;
   import modules.rechargeThank3.view.RTRechargeMediator;
   import modules.rechargeThank3.view.RTShopMediator;
   import modules.rechargeThank3.view.RTSuperMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RechargeThank3Mediator extends BasicMediator
   {
      
      private var viewer:RechargeThank3Module;
      
      public function RechargeThank3Mediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as RechargeThank3Module;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         viewer.showHide(1);
         switch(param1.data)
         {
            case 0:
               facade.sendNotification("OPEN_RECHARGE");
               break;
            case 1:
               viewer.showHide(0);
               facade.sendNotification("OPEN_SUPER");
               break;
            case 2:
               facade.sendNotification("OPEN_SHOP");
               break;
            case 3:
               facade.sendNotification("OPEN_GIFT");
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
         facade.registerMediator(new RTSuperMediator("RT_SUPER",viewComponent,moduleName));
         facade.registerMediator(new RTShopMediator("RT_SHOP_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new RTGiftMediator("RT_GIFT",viewComponent,moduleName));
         facade.registerMediator(new RTRechargeMediator("RT_RECHARGE",viewComponent,moduleName));
         facade.registerMediator(new RTMidAutumnMediator("RT_MID_AUT_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btn_zq")
         {
            facade.sendNotification("OPEN_MID_AUT");
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("CMD_GIVE_ITEM");
         nameList.push("UPDATE_MONEY");
         nameList.push("UPDATE_BAOQUAN");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CMD_GIVE_ITEM":
            case "UPDATE_MONEY":
            case "UPDATE_BAOQUAN":
               break;
            default:
               return;
         }
         if(viewer.parent)
         {
            viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("RechargeThankProxy");
         facade.removeMediator("RT_SHOP_MEDIATOR");
         facade.removeMediator("RT_SUPER");
         facade.removeMediator("RT_GIFT");
         facade.removeMediator("RT_RECHARGE");
         facade.removeMediator("RT_MID_AUT_MEDIATOR");
      }
   }
}

