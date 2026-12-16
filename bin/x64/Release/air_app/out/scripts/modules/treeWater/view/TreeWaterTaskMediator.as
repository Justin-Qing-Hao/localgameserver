package modules.treeWater.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.treeWater.model.TreeWaterProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TreeWaterTaskMediator extends EventMediator
   {
      
      private var viewer:TreeWaterTaskView = new TreeWaterTaskView();
      
      private var proxy:TreeWaterProxy;
      
      public function TreeWaterTaskMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("TreeWaterProxy") as TreeWaterProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.commit({"qId":param1.data.id});
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TREE_WATER_TASK","CLOSE_VIEW","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_TREE_WATER_TASK":
               container.addChild(viewer);
               break;
            case "UPDATE_ITEM":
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

