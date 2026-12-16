package modules.game45.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.game45.model.Game45Proxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GameControlMediator extends EventMediator
   {
      
      private var viewer:GameControlView = new GameControlView();
      
      private var proxy:Game45Proxy;
      
      public function GameControlMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("Game45Proxy") as Game45Proxy;
         viewer.newAddEventListener("event-click",onClick);
         viewer.newAddEventListener("change",onChange);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(2 === _loc2_)
         {
            facade.sendNotification("OPEN_GAME_ANSWER");
         }
      }
      
      protected function onChange(param1:MoonEvent) : void
      {
         proxy.start({
            "type":1,
            "point":Number(param1.data)
         });
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               facade.sendNotification("CLOSE_MODULE");
               break;
            case "btn_start":
               if(BagModelManager.getIns().getUseItemNumById(101048051))
               {
                  proxy.start({"type":0});
               }
               else
               {
                  proxy.alert(0,"道具不足");
               }
               break;
            case "btn_start_gold":
               viewer.addDiceView();
               break;
            case "btn_task":
               facade.sendNotification("OPEN_GAME_TASK");
               break;
            case "btn_shop":
               proxy.openModule("shop",34);
               break;
            case "btn_bb":
               proxy.openModule("backpack");
               break;
            case "btnResolve":
               proxy.openModule("gemResolve",{"type":"RESOLVE_SECRETTEM_OPEN"});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_GAME_CONTROL","START_GO","UPDATE_MONEY","UPDATE_TASK_NAVIGATE","BAG_ADD_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_GAME_CONTROL":
               container.addChild(viewer);
               break;
            case "START_GO":
               viewer.startGo();
               viewer.updateMoney();
               break;
            case "UPDATE_MONEY":
            case "UPDATE_TASK_NAVIGATE":
            case "BAG_ADD_ITEM":
               if(viewer.parent)
               {
                  viewer.updateMoney();
                  viewer.updateRed();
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

