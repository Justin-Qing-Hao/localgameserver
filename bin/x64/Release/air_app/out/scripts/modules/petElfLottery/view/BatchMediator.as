package modules.petElfLottery.view
{
   import flash.display.Sprite;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import modules.EventMediator;
   import modules.petElfLottery.model.PELProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class BatchMediator extends EventMediator
   {
      
      private var viewer:BatchView = new BatchView();
      
      private var proxy:PELProxy;
      
      private var time:Number;
      
      public function BatchMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PELProxy") as PELProxy;
         viewer.newAddEventListener("event-click",sendMessage);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         viewer.removeFromParent();
      }
      
      protected function sendMessage(param1:MoonEvent = null) : void
      {
         if(viewer.parent && viewer.isContinue)
         {
            proxy.getReward(viewer.data,true);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_BATCH_MEDIATOR","CMD_GIVE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_BATCH_MEDIATOR":
               container.addChild(viewer);
               viewer.setData(param1.getBody());
               break;
            case "CMD_GIVE_ITEM":
               if(viewer.parent)
               {
                  time = setTimeout(sendMessage,500);
                  viewer.updateData(param1.getBody());
               }
         }
      }
      
      override public function onRemove() : void
      {
         clearTimeout(time);
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

