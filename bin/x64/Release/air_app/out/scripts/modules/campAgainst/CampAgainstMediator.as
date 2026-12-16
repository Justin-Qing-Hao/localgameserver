package modules.campAgainst
{
   import com.ywxgame.models.manager.ActivityManager;
   import modules.BasicMediator;
   import modules.campAgainst.model.CampAgainstProxy;
   import modules.campAgainst.view.CACountMediator;
   import modules.campAgainst.view.CAWhoMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CampAgainstMediator extends BasicMediator
   {
      
      private var viewer:CampAgainstModule;
      
      private var proxy:CampAgainstProxy;
      
      public function CampAgainstMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as CampAgainstModule;
         viewer.newAddEventListener("change",onSendMessage);
         viewer.newAddEventListener("event-click",onSendMessage2);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_WHO");
      }
      
      private function onSendMessage2(param1:MoonEvent) : void
      {
         var data:Object;
         var str:String;
         var send:*;
         var e:MoonEvent = param1;
         if(e.dataType == 1)
         {
            proxy.rewardLevel({});
         }
         else
         {
            send = function():void
            {
               proxy.rewardWinLost(data);
            };
            data = e.data;
            if(data.double == 1)
            {
               str = Unify.tip(1042,ActivityManager.getIns().campAgainstHelp.doubleTicket);
               proxy.againSure(0,"确定" + str + "？").backFunction = send;
            }
            else
            {
               send();
            }
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new CampAgainstProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new CACountMediator("MED_COUNT",viewComponent,moduleName));
         facade.registerMediator(new CAWhoMediator("MED_WHO",viewComponent,moduleName));
         request();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btn_count")
         {
            facade.sendNotification("OPEN_COUNT");
         }
         else if(param1 == "btn_open")
         {
            proxy.openModule(ActivityManager.getIns().campAgainstHelp.openModule,null,true);
         }
      }
      
      protected function request() : void
      {
         proxy.getHeat({});
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_HEAT");
         nameList.push("UPDATE_REWARD");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_HEAT":
               viewer.update();
               break;
            case "UPDATE_REWARD":
               viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("CampAgainstProxy");
         facade.removeMediator("MED_COUNT");
         facade.removeMediator("MED_WHO");
      }
   }
}

