package modules.timeBoat
{
   import modules.BasicMediator;
   import modules.timeBoat.model.TimeBoatProxy;
   import modules.timeBoat.view.TimeEnergyMediator;
   import modules.timeBoat.view.TimeGiftMediator;
   import org.moon.event.MoonEvent;
   
   public class TimeBoatMediator extends BasicMediator
   {
      
      private var viewer:TimeBoatModule;
      
      private var proxy:TimeBoatProxy;
      
      public function TimeBoatMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as TimeBoatModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         var _loc3_:String = param1.data.name;
         switch(_loc3_)
         {
            case "timeEnergy":
               facade.sendNotification("OPEN_TIME_ENERGY");
               return;
            case "timeGift":
               facade.sendNotification("OPEN_TIME_GIFT");
               return;
            case "shop":
               proxy.openModule(_loc3_,{"type":6},true);
               return;
            case "midShop":
               proxy.openModule("midAutumnPt","shop",true);
               return;
            default:
               var _loc2_:Array = _loc3_.split("_");
               if(_loc3_.split("_").length == 2)
               {
                  if(_loc2_[0] == "shop")
                  {
                     proxy.openModule("shop",_loc2_[1],true);
                     return;
                  }
                  if(_loc2_[0] == "activityAlone")
                  {
                     proxy.openModule("activityAlone",_loc2_[1],true);
                     return;
                  }
               }
               proxy.openModule(_loc3_,null,true);
               return;
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         var _loc2_:Object = param1.localData;
         if(_loc2_)
         {
            facade.sendNotification(_loc2_.type);
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new TimeBoatProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new TimeEnergyMediator("TIME_ENERGY_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new TimeGiftMediator("TIME_GIFT_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("TimeBoatProxy");
         facade.removeMediator("TIME_ENERGY_MEDIATOR");
         facade.removeMediator("TIME_GIFT_MEDIATOR");
      }
   }
}

