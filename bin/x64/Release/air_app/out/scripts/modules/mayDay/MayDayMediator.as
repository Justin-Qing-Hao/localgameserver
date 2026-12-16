package modules.mayDay
{
   import modules.BasicMediator;
   import modules.mayDay.model.MayDayProxy;
   import modules.mayDay.view.MayDayBattleMediator;
   import modules.mayDay.view.MayDayReward2Mediator;
   import modules.mayDay.view.MayDayRewardMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MayDayMediator extends BasicMediator
   {
      
      private var viewer:MayDayModule;
      
      private var proxy:MayDayProxy;
      
      public function MayDayMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as MayDayModule;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("change",onChange);
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1.data == 1)
         {
            facade.sendNotification("OPEN_REWARD_1");
         }
         else if(param1.data == 2)
         {
            facade.sendNotification("OPEN_REWARD_2");
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:int = int(param1.data);
         if(_loc2_ == 0)
         {
            proxy.beginKill({});
         }
         else
         {
            proxy.beginKillWithTicket({});
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new MayDayProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new MayDayBattleMediator("BATTLE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new MayDayRewardMediator("REWARD_1_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new MayDayReward2Mediator("REWARD_2_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btnShop")
         {
            facade.sendNotification("CMD_CREATE_MODULE",15,"shop");
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("start kill");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("start kill" === _loc2_)
         {
            viewer.getMainPanel().visible = false;
            facade.sendNotification("OPEN_BATTLE");
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("MayDayProxy");
         facade.removeMediator("BATTLE_MEDIATOR");
         facade.removeMediator("REWARD_1_MEDIATOR");
         facade.removeMediator("REWARD_2_MEDIATOR");
      }
   }
}

