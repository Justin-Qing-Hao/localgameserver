package modules.timeBoat.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.timeBoat.model.TimeBoatProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TimeEnergyMediator extends EventMediator
   {
      
      private var viewer:TimeEnergyView = new TimeEnergyView();
      
      private var proxy:TimeBoatProxy;
      
      public function TimeEnergyMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("TimeBoatProxy") as TimeBoatProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:* = param1.data.type;
         var _loc3_:* = param1.data.vo;
         if(_loc2_ == 1)
         {
            proxy.buy(_loc3_);
         }
         else if(_loc2_ == 2)
         {
            facade.sendNotification("CLOSE_MODULE");
            facade.sendNotification("CMD_CREATE_MODULE",_loc3_.openModuleParam,_loc3_.openModule);
         }
         else if(_loc2_ == "propItem")
         {
            facade.sendNotification("CMD_USE_ITEM",param1.data);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else
         {
            viewer.addPropPanel();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TIME_ENERGY","UPDATE_MONEY","USE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_TIME_ENERGY":
               container.addChild(viewer);
               viewer.updateMoney();
               break;
            case "UPDATE_MONEY":
               viewer.update();
               break;
            case "USE_ITEM":
               viewer.alert(0,"使用成功，时光能量+1");
               viewer.updatePropPanel();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

