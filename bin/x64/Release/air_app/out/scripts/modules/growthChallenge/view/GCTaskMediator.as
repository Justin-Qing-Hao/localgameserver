package modules.growthChallenge.view
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.growthChallenge.view.child.HW1Mediator;
   import modules.growthChallenge.view.child.HW2Mediator;
   import modules.growthChallenge.view.controller.BuyWelfareCommand;
   import modules.growthChallenge.view.controller.GetRewardCommand;
   import modules.holidayWelfare.model.HWProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GCTaskMediator extends EventMediator
   {
      
      private var viewer:GCTaskView = new GCTaskView();
      
      private var proxy:HWProxy;
      
      public function GCTaskMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("close_gc_view_task");
         if(param1.data == 0)
         {
            facade.sendNotification("OPEN_HW1");
         }
         else
         {
            facade.sendNotification("OPEN_HW2");
         }
      }
      
      override public function onRegister() : void
      {
         proxy = new HWProxy("HWProxy");
         facade.registerProxy(proxy);
         facade.registerMediator(new HW1Mediator("HW1_MEDIATOR",viewComponent,viewer.getModuleName()));
         facade.registerMediator(new HW2Mediator("HW2_MEDIATOR",viewComponent,viewer.getModuleName()));
         facade.registerCommand("BUY_WELFARE",BuyWelfareCommand);
         facade.registerCommand("GET_REWARD",GetRewardCommand);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TASK","close_gc_view","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:MovieClip = param1.getBody() as MovieClip;
         switch(param1.getName())
         {
            case "close_gc_view":
               viewer.removeFromParent();
               break;
            case "OPEN_TASK":
               _loc2_.addChild(viewer);
               break;
            case "UPDATE_ITEM":
               if(viewer.parent)
               {
                  viewer.updateRedPoint();
               }
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("HW1_MEDIATOR");
         facade.removeMediator("HW2_MEDIATOR");
         facade.removeCommand("BUY_WELFARE");
         facade.removeCommand("GET_REWARD");
         facade.removeProxy("HWProxy");
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

