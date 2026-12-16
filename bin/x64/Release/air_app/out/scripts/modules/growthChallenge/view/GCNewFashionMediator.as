package modules.growthChallenge.view
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.dailyTask.model.DailyTaskProxy;
   import modules.growthChallenge.view.child.DTItemMediator;
   import modules.growthChallenge.view.child.DTRewardMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GCNewFashionMediator extends EventMediator
   {
      
      private var viewer:GCNewFashionView = new GCNewFashionView();
      
      private var proxy:DailyTaskProxy;
      
      public function GCNewFashionMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_REWARD",param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_shop")
         {
            proxy.openShop(22);
         }
      }
      
      override public function onRegister() : void
      {
         proxy = new DailyTaskProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new DTItemMediator("DT_ITEM_MEDIATOR",viewComponent,viewer.getModuleName()));
         facade.registerMediator(new DTRewardMediator("DT_REWARD_MEDIATOR",viewComponent,viewer.getModuleName()));
         facade.sendNotification("OPEN_ITEM");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_NEW_FASHION","close_gc_view","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:MovieClip = param1.getBody() as MovieClip;
         switch(param1.getName())
         {
            case "close_gc_view":
               viewer.removeFromParent();
               break;
            case "OPEN_NEW_FASHION":
               _loc2_.addChild(viewer);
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
         facade.removeMediator("DT_ITEM_MEDIATOR");
         facade.removeMediator("DT_REWARD_MEDIATOR");
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

