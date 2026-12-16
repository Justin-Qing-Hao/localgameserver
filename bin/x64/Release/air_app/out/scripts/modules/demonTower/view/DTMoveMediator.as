package modules.demonTower.view
{
   import com.ywxgame.models.manager.DTManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.demonTower.model.DTProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DTMoveMediator extends EventMediator
   {
      
      private var viewer:DTMoveView = new DTMoveView();
      
      private var proxy:DTProxy;
      
      public function DTMoveMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("DTProxy") as DTProxy;
         viewer.newAddEventListener("complete",onComplete);
      }
      
      protected function onComplete(param1:MoonEvent) : void
      {
         proxy.getInfo(DTManager.getIns().currId);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_DT_MOVE","UPDATE_DATA"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_DT_MOVE":
               container.addChild(viewer);
               break;
            case "UPDATE_DATA":
               viewer.updateItem();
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

