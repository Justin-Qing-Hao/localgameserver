package modules.dragonBoat
{
   import modules.BasicMediator;
   import modules.dragonBoat.model.DragonBoatProxy;
   import modules.dragonBoat.view.DBRowingMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DragonBoatMediator extends BasicMediator
   {
      
      private var viewer:DragonBoatModule;
      
      private var proxy:DragonBoatProxy;
      
      public function DragonBoatMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as DragonBoatModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         if(e.dataType == "start")
         {
            proxy.start({});
         }
         else if(e.dataType == "startTicket")
         {
            viewer.againSure(0,"是否花费" + e.data + "点券再次起航").backFunction = (function():*
            {
               var back:Function;
               return back = function():void
               {
                  proxy.startTicket({});
               };
            })();
         }
         else
         {
            proxy.reward(e.data);
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new DragonBoatProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new DBRowingMediator("DB_ROWING_MEDIATOR",viewComponent,moduleName));
         proxy.getDataInfo({});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btn_shop")
         {
            facade.sendNotification("CMD_CREATE_MODULE",16,"shop");
         }
         else if(param1 == "btn_openWeb")
         {
            viewer.openWeb();
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("scene.activityHandler.getDragonData");
         nameList.push("scene.activityHandler.beginDragonBoat");
         nameList.push("scene.activityHandler.endDragonBoat");
         nameList.push("scene.activityHandler.getDragonReward");
         nameList.push("UPDATE_SHOP");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "scene.activityHandler.beginDragonBoat":
               facade.sendNotification("OPEN_DB_ROWING");
               break;
            case "scene.activityHandler.getDragonData":
            case "scene.activityHandler.getDragonReward":
            case "scene.activityHandler.endDragonBoat":
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_SHOP":
               viewer.updateMoney();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("DragonBoatProxy");
         facade.removeMediator("DB_ROWING_MEDIATOR");
      }
   }
}

