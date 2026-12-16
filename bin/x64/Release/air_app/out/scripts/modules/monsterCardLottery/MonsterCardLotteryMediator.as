package modules.monsterCardLottery
{
   import modules.BasicMediator;
   import modules.monsterCardLottery.model.MCLProxy;
   import modules.monsterCardLottery.view.MCLPropMediator;
   import org.moon.event.MoonEvent;
   
   public class MonsterCardLotteryMediator extends BasicMediator
   {
      
      private var viewer:MonsterCardLotteryModule;
      
      public function MonsterCardLotteryMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as MonsterCardLotteryModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("UPDATE_DATA",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new MCLProxy());
         facade.registerMediator(new MCLPropMediator("MCL_PROP_MEDIATOR",viewComponent,moduleName));
         facade.sendNotification("OPEN_MCL_PROP");
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("MCLProxy");
         facade.removeMediator("MCL_PROP_MEDIATOR");
      }
   }
}

