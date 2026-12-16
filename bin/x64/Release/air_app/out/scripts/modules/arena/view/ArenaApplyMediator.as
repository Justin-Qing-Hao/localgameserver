package modules.arena.view
{
   import flash.display.Sprite;
   import models.managers.UserModelManager;
   import modules.EventMediator;
   import modules.arena.model.ArenaProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ArenaApplyMediator extends EventMediator
   {
      
      protected var viewer:ArenaApplyView = new ArenaApplyView();
      
      protected var proxy:ArenaProxy;
      
      public function ArenaApplyMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("ArenaProxy") as ArenaProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Object = {"index":0};
         if(viewer.getModuleName() == "arenaPet")
         {
            proxy.getApply(_loc2_);
            return;
         }
         if(UserModelManager.getIns().playerUserVo2 == null)
         {
            proxy.getApply(_loc2_);
         }
         else
         {
            facade.sendNotification("CMD_SELECT_PLAYER",{
               "backFun":proxy.getApply,
               "param":_loc2_
            },"ARENA_APPLY_MEDIATOR");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ARENA_APPLY","CLOSE_VIEW","UPDATE_ARENA_DATA"];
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
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_ARENA_APPLY":
               container.addChild(viewer);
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

