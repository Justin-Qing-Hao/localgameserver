package modules.freeMaze.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.freeMaze.model.FMProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FMRankMediator extends EventMediator
   {
      
      private var viewer:FMRankView = new FMRankView();
      
      private var proxy:FMProxy;
      
      public function FMRankMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("FMProxy") as FMProxy;
         viewer.newAddEventListener("change",onSendMessage);
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(param1.data == "close")
         {
            viewer.removeFromParent();
         }
         else if(param1.data == "random")
         {
            proxy.rank({
               "page":1,
               "type":110
            });
         }
         else
         {
            viewer.addCover(2);
            proxy.getMazeData(param1.data);
         }
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         proxy.rank(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_RANK","RANK_UPDATE","OPEN_GAME"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_RANK":
               container.addChild(viewer);
               break;
            case "RANK_UPDATE":
               viewer.setData(param1.getBody());
               break;
            case "OPEN_GAME":
               viewer.removeCover();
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

