package modules.treeWater.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.treeWater.model.TreeWaterProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TreeWaterFriendMediator extends EventMediator
   {
      
      private var viewer:TreeWaterFriendView = new TreeWaterFriendView();
      
      private var proxy:TreeWaterProxy;
      
      public function TreeWaterFriendMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("TreeWaterProxy") as TreeWaterProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               viewer.removeFromParent();
               break;
            case "btnWater1":
               proxy.friendWater({"rid":viewer.rid});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TREE_WATER_FRIEND","scene.activityHandler.treePlantingWater_other","PLAYER_EFFECT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_TREE_WATER_FRIEND":
            case "scene.activityHandler.treePlantingWater_other":
               container.addChild(viewer);
               viewer.updateData(param1.getBody().data);
               break;
            case "PLAYER_EFFECT":
               if(viewer.parent)
               {
                  viewer.kettle.gotoAndPlay(1);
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

