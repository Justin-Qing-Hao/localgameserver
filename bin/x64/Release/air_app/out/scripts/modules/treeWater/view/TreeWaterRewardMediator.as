package modules.treeWater.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.treeWater.model.TreeWaterProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TreeWaterRewardMediator extends EventMediator
   {
      
      private var viewer:TreeWaterRewardView = new TreeWaterRewardView();
      
      private var proxy:TreeWaterProxy;
      
      public function TreeWaterRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("TreeWaterProxy") as TreeWaterProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.reward({"index":param1.data});
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TREE_WATER_REWARD","UPDATE_TREE","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_TREE_WATER_REWARD":
               container.addChild(viewer);
               viewer.update();
               break;
            case "UPDATE_TREE":
               if(viewer.parent)
               {
                  viewer.update();
               }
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

