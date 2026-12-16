package modules.whiteDragonTask.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.whiteDragonTask.model.WDTProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WDTDoubleMediator extends EventMediator
   {
      
      private var viewer:WDTDoubleView = new WDTDoubleView();
      
      private var proxy:WDTProxy;
      
      public function WDTDoubleMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("WDTProxy") as WDTProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnGet")
         {
            proxy.commit({"qId":WDTProxy.help.buffTaskId});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_DOUBLE","CLOSE_VIEW","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_DOUBLE":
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

