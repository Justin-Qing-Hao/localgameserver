package modules.loverDay.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.loverDay.model.LoverDayProxy;
   import modules.loverDay.view.item.LDBuyView;
   import modules.loverDay.view.item.LDCodeView;
   import modules.loverDay.view.item.LDListView;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class LDEveryDayMediator extends EventMediator
   {
      
      private var viewer:LDEveryDayView = new LDEveryDayView();
      
      private var proxy:LoverDayProxy;
      
      private var codeView:LDCodeView;
      
      private var buyView:LDBuyView;
      
      private var listView:LDListView;
      
      private var isClickOpen:Boolean = false;
      
      public function LDEveryDayMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("LoverDayProxy") as LoverDayProxy;
         viewer.newAddEventListener("event-click",onClick);
         codeView = new LDCodeView(param3);
         codeView.newAddEventListener("change",onCodeHandler);
         listView = new LDListView(param3);
         listView.newAddEventListener("add",onBuyCode);
         buyView = new LDBuyView(param3);
         buyView.newAddEventListener("add",onBuyCode);
         proxy.refreshCode({});
      }
      
      protected function onCodeHandler(param1:MoonEvent) : void
      {
         proxy.activeCode(param1.data);
      }
      
      protected function onBuyCode(param1:MoonEvent) : void
      {
         if(param1.currentTarget == listView)
         {
            viewer.addChild(buyView);
            buyView.reset();
         }
         else
         {
            proxy.buyCode(param1.data);
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(param1.data == 1)
         {
            proxy.getDayReward({});
         }
         else
         {
            proxy.getCode({});
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnShare")
         {
            isClickOpen = true;
            proxy.refreshCode({});
         }
         else if(param1 == "btnUse")
         {
            viewer.addChild(codeView);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_EVERYDAY","CLOSE_VIEW","UPDATE_CODE","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_EVERYDAY":
               container.addChild(viewer);
               break;
            case "UPDATE_CODE":
               if(isClickOpen)
               {
                  viewer.addChild(listView);
                  listView.update();
               }
               viewer.update();
               break;
            case "UPDATE_ITEM":
               if(viewer.parent)
               {
                  viewer.update();
               }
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

