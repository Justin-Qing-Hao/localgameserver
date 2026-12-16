package modules.wing.view
{
   import com.ywxgame.models.manager.WingManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.wing.model.WingProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WashFeatherMediator extends EventMediator
   {
      
      private var viewer:WashFeatherView = new WashFeatherView();
      
      private var proxy:WingProxy;
      
      public function WashFeatherMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("WingProxy") as WingProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         facade.sendNotification("UPDATE_SURE_OLD_DATA",viewer.featherItemVo);
         viewer.featherItemVo = null;
         proxy.featherRest(viewer.param);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
            facade.sendNotification("CLOSE_WASH");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WING_WASH","UPDATE_FEATHER","UPDATE_MONEY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_WING_WASH":
               container.addChild(viewer);
               viewer.update();
               break;
            case "UPDATE_FEATHER":
               WingManager.getIns().updateWashFeather(param1.getBody());
               if(viewer.parent)
               {
                  viewer.updateFeather(param1.getBody());
               }
               break;
            case "UPDATE_MONEY":
               viewer.updateMoney();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.newRemoveEventListener("event-click",onClick);
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

