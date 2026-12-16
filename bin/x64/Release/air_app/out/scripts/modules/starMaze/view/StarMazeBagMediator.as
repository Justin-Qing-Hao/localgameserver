package modules.starMaze.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.starMaze.model.StarMazeProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class StarMazeBagMediator extends EventMediator
   {
      
      private var viewer:StarMazeBagView = new StarMazeBagView();
      
      private var proxy:StarMazeProxy;
      
      public function StarMazeBagMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MidAutumnProxy") as StarMazeProxy;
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
         return ["OPEN_STAR_MAZE_BAG"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_STAR_MAZE_BAG" === _loc2_)
         {
            container.addChild(viewer);
            viewer.update();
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

