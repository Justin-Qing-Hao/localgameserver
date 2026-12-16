package modules.dailyTask
{
   import modules.BasicMediator;
   import modules.dailyTask.model.DailyTaskProxy;
   import modules.dailyTask.view.DTItemMediator;
   import modules.dailyTask.view.DTRewardMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DailyTaskMediator extends BasicMediator
   {
      
      private var viewer:DailyTaskModule;
      
      private var proxy:DailyTaskProxy;
      
      public function DailyTaskMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as DailyTaskModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_REWARD",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new DailyTaskProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new DTItemMediator("DT_ITEM_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new DTRewardMediator("DT_REWARD_MEDIATOR",viewComponent,moduleName));
         facade.sendNotification("OPEN_ITEM");
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btn_shop")
         {
            proxy.openShop(22);
         }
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
            viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("DailyTaskProxy");
         facade.removeMediator("DT_ITEM_MEDIATOR");
         facade.removeMediator("DT_REWARD_MEDIATOR");
      }
   }
}

