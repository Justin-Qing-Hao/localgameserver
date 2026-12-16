package modules.arena.view
{
   import flash.display.Sprite;
   import models.managers.UserModelManager;
   import modules.EventMediator;
   import modules.arena.model.ArenaProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ArenaReportMediator extends EventMediator
   {
      
      protected var viewer:ArenaReportView = new ArenaReportView();
      
      protected var proxy:ArenaProxy;
      
      public function ArenaReportMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("ArenaProxy") as ArenaProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         proxy.getUserData(_loc2_);
      }
      
      protected function startFight(param1:Object) : void
      {
         param1["myIndex"] = 0;
         if(viewer.getModuleName() == "arenaPet")
         {
            proxy.startFightTicket(param1);
            return;
         }
         if(UserModelManager.getIns().playerUserVo2 == null)
         {
            proxy.startFightTicket(param1);
         }
         else
         {
            facade.sendNotification("CMD_SELECT_PLAYER",{
               "backFun":proxy.startFightTicket,
               "param":param1
            },"ARENA_HOME_MEDIATOR");
         }
      }
      
      override protected function renderComplete() : void
      {
         super.renderComplete();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ARENA_REPORT","CLOSE_VIEW","UPDATE_ARENA_DATA","UPDATE_PK_DATA"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_ARENA_DATA":
               if(viewer.parent)
               {
                  viewer.setData(param1.getBody());
               }
               break;
            case "UPDATE_PK_DATA":
               if(viewer.parent)
               {
                  startFight(param1.getBody());
               }
               break;
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_ARENA_REPORT":
               container.addChild(viewer);
               proxy.getReport({});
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

