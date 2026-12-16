package modules.starMaze.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.starMaze.model.StarMazeProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class StarMazeEventMediator extends EventMediator
   {
      
      private var viewer:StarMazeEventView = new StarMazeEventView();
      
      private var proxy:StarMazeProxy;
      
      public function StarMazeEventMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MidAutumnProxy") as StarMazeProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.event(param1.data);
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
         return ["OPEN_STAR_MAZE_EVENT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_STAR_MAZE_EVENT" === _loc2_)
         {
            container.addChild(viewer);
            viewer.setData({"id":param1.getBody().param});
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

