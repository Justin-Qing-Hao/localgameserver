package modules.freeMaze.view
{
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import modules.EventMediator;
   import modules.freeMaze.model.FMDataVo;
   import modules.freeMaze.model.FMProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FMGameMediator extends EventMediator
   {
      
      private var viewer:FMGameView = new FMGameView();
      
      private var proxy:FMProxy;
      
      private var type:String;
      
      public function FMGameMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("FMProxy") as FMProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         if(e.dataType == "RETURN_RANK")
         {
            viewer.removeFromParent();
            if(type == "ALONE_PLAY_GAME_START")
            {
               facade.sendNotification("ALONE_PLAY_GAME_OVER");
            }
            return;
         }
         if(e.data.type == "game over")
         {
            if(e.dataType == "RESTART_MAZE")
            {
               proxy.startFight();
               setTimeout((function():*
               {
                  var delay:Function;
                  return delay = function():void
                  {
                     viewer.restart();
                  };
               })(),1000);
            }
            else
            {
               viewer.removeFromParent();
            }
         }
         else
         {
            proxy.end(e.data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_GAME","game reward","ALONE_PLAY_GAME_START"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_GAME":
            case "ALONE_PLAY_GAME_START":
               container.addChild(viewer);
               viewer.setData(param1.getBody());
               break;
            case "game reward":
               viewer.setReward(param1.getBody());
         }
         if(param1.getName() == "ALONE_PLAY_GAME_START")
         {
            type = "ALONE_PLAY_GAME_START";
            proxy.setFightMazeData(param1.getBody() as FMDataVo);
            proxy.startFight();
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

