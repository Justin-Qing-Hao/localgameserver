package modules.tongtianRiver
{
   import modules.BasicMediator;
   import modules.tongtianRiver.model.TTRProxy;
   import modules.tongtianRiver.view.TTRApplyMediator;
   import modules.tongtianRiver.view.TTREmployeMediator;
   import modules.tongtianRiver.view.TTRLogMediator;
   import modules.tongtianRiver.view.TTROriginMediator;
   import modules.tongtianRiver.view.TTRShipMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TongtianRiverMediator extends BasicMediator
   {
      
      private var viewer:TongtianRiverModule;
      
      private var proxy:TTRProxy;
      
      public function TongtianRiverMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as TongtianRiverModule;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("TIME_OVER",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.type == "TIME_OVER")
         {
            proxy.myEvent({});
         }
         else if(param1.data == "getReward")
         {
            proxy.getReward({});
         }
         else
         {
            proxy.removeCd({});
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new TTRProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new TTRShipMediator("TTR_SHIP_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new TTROriginMediator("TTR_ORIGIN_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new TTREmployeMediator("TTR_EMPLOYE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new TTRLogMediator("TTR_LOG_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new TTRApplyMediator("TTR_APPLY_MEDIATOR",viewComponent,moduleName));
         facade.sendNotification("OPEN_TTR_SHIP");
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         proxy.myEvent({});
         proxy.employeNum({});
         viewer.setRefreshTime();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         switch(param1)
         {
            case "btn_origin":
               if(viewer.hasEscortNum)
               {
                  facade.sendNotification("OPEN_TTR_ORIGIN");
               }
               else
               {
                  viewer.alert(0,"护送次数已用尽");
               }
               break;
            case "btn_shop":
               proxy.openShop(26);
               break;
            case "btn_log":
               facade.sendNotification("OPEN_TTR_LOG");
               break;
            case "btn_refresh":
               proxy.getEscortList({});
               viewer.setRefreshTime();
               break;
            case "btn_apply":
               facade.sendNotification("OPEN_TTR_APPLY");
               break;
            case "btn_upgarde":
               viewer.alert(0,"暂未开放");
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_DATA");
         nameList.push("UPDATE_MY_EVENT");
         nameList.push("UPDATE_NUM");
         nameList.push("UPDATE_MY_REWARD");
         nameList.push("UPDATE_CD");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_DATA":
               viewer.updateData();
               break;
            case "UPDATE_MY_EVENT":
               viewer.updateMyEvent();
               break;
            case "UPDATE_MY_REWARD":
               viewer.updateMyReward(param1.getBody());
               break;
            case "UPDATE_NUM":
               viewer.updateNum();
               break;
            case "UPDATE_CD":
               viewer.showReward();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("TTRProxy");
         facade.removeMediator("TTR_SHIP_MEDIATOR");
         facade.removeMediator("TTR_ORIGIN_MEDIATOR");
         facade.removeMediator("TTR_EMPLOYE_MEDIATOR");
         facade.removeMediator("TTR_LOG_MEDIATOR");
         facade.removeMediator("TTR_APPLY_MEDIATOR");
      }
   }
}

