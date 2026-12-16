package modules.petHorse.view
{
   import flash.display.Sprite;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import modules.EventMediator;
   import modules.petHorse.model.PetHorseProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PHBatchMediator extends EventMediator
   {
      
      private var viewer:PHBatchView = new PHBatchView();
      
      private var proxy:PetHorseProxy;
      
      private var time:Number;
      
      private var data:Object;
      
      public function PHBatchMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PetHorseProxy") as PetHorseProxy;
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
            data.data["count"] = viewer.data.count;
            proxy.batchUseItem(data.data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_BATCH_MEDIATOR","CMD_CONSUME_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_BATCH_MEDIATOR":
               container.addChild(viewer);
               data = param1.getBody();
               viewer.setData(data.itemVo);
               break;
            case "CMD_CONSUME_ITEM":
               if(viewer.parent)
               {
                  time = setTimeout(sendMessage,100);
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

