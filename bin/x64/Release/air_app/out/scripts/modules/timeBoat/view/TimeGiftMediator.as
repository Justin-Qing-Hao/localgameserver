package modules.timeBoat.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.timeBoat.model.TimeBoatProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TimeGiftMediator extends EventMediator
   {
      
      private var viewer:TimeGiftView = new TimeGiftView();
      
      private var proxy:TimeBoatProxy;
      
      public function TimeGiftMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("TimeBoatProxy") as TimeBoatProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         if(e.data == 1)
         {
            proxy.getTimeGift({"double":0});
         }
         else
         {
            viewer.againSure(0,viewer.tips).backFunction = (function():*
            {
               var back:Function;
               return back = function():void
               {
                  proxy.getTimeGift({"double":1});
               };
            })();
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TIME_GIFT","CMD_GIVE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_TIME_GIFT":
               if(viewer.day > 0)
               {
                  container.addChild(viewer);
               }
               else
               {
                  viewer.alert(483);
               }
               break;
            case "CMD_GIVE_ITEM":
               viewer.removeFromParent();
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

