package modules.starMaze.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.starMaze.model.StarMazeProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class StarMazeRewardMediator extends EventMediator
   {
      
      private var viewer:StarMazeRewardView = new StarMazeRewardView();
      
      private var proxy:StarMazeProxy;
      
      public function StarMazeRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MidAutumnProxy") as StarMazeProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(param1.data.type == 0)
         {
            proxy.weekBox(param1.data);
         }
         else
         {
            proxy.weekBoxTicket(param1.data);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            this.viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_STAR_MAZE_REWARD","NF_UPDATE_COIN_STRENGTH"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_STAR_MAZE_REWARD":
               container.addChild(viewer);
               break;
            case "NF_UPDATE_COIN_STRENGTH":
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

