package modules.treeWater.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.treeWater.model.TreeWaterProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TreeWaterLogMediator extends EventMediator
   {
      
      private var viewer:TreeWaterLogView = new TreeWaterLogView();
      
      private var proxy:TreeWaterProxy;
      
      public function TreeWaterLogMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("TreeWaterProxy") as TreeWaterProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:String = param1;
         if("btn_close" === _loc2_)
         {
            viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_T_W_LOG","scene.activityHandler.treePlantingExpLog"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_T_W_LOG":
               container.addChild(viewer);
               proxy.log({});
               break;
            case "scene.activityHandler.treePlantingExpLog":
               viewer.updateData(param1.getBody());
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

