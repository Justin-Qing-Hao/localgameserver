package modules.monthCard
{
   import modules.BasicMediator;
   import modules.monthCard.model.MonthCardProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MonthCardMediator extends BasicMediator
   {
      
      private var viewer:MonthCardModule;
      
      private var proxy:MonthCardProxy;
      
      public function MonthCardMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as MonthCardModule;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         proxy.buy(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         switch(param1)
         {
            case "btn_get":
               proxy.getReward({});
               break;
            case "btn_recharge":
               Unify.goTopUp();
               break;
            case "btn_mall":
               facade.sendNotification("CMD_CREATE_MODULE",null,"mallYuanbao");
               this.removeMySelf();
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new MonthCardProxy();
         facade.registerProxy(proxy);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_DATA" === _loc2_)
         {
            viewer.update();
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_DATA");
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

