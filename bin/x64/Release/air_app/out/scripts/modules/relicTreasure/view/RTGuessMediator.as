package modules.relicTreasure.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.relicTreasure.model.RelicTreasureProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RTGuessMediator extends EventMediator
   {
      
      private var viewer:RTGuessView = new RTGuessView();
      
      private var proxy:RelicTreasureProxy;
      
      public function RTGuessMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("RelicTreasureProxy") as RelicTreasureProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.endRelic(param1.data);
         viewer.addCover(1);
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
         return ["OPEN_RT_GUESS","UPDATE_EVENT","UPDATE_VIEW","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "UPDATE_VIEW":
               if(viewer.parent)
               {
                  viewer.setShow(param1.getBody());
               }
               break;
            case "UPDATE_EVENT":
               if(viewer.parent)
               {
                  viewer.updateEvent(param1.getBody());
               }
               break;
            case "OPEN_RT_GUESS":
               container.addChild(viewer);
               viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

