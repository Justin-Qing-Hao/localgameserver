package modules.treeKing.view
{
   import flash.display.Sprite;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.DungeonHelperVo;
   import modules.EventMediator;
   import modules.treeKing.model.TreeKingProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TKCommonMediator extends EventMediator
   {
      
      private var viewer:TKCommonView = new TKCommonView();
      
      private var proxy:TreeKingProxy;
      
      public function TKCommonMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MidAutumnProxy") as TreeKingProxy;
         viewer.newAddEventListener("event-down",onSendMessage);
         viewer.newAddEventListener("event-click",onSweep);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_COMMON","UPDATE_SWEEP","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_COMMON":
               container.addChild(viewer);
               break;
            case "UPDATE_SWEEP":
               if(viewer.parent)
               {
                  viewer.update();
               }
         }
      }
      
      private function onSweep(param1:MoonEvent) : void
      {
         facade.sendNotification("CMD_CREATE_MODULE",param1.data,"sweep");
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:DungeonHelperVo = param1.data as DungeonHelperVo;
         if(viewer.freeNum > 0)
         {
            CommandModelManager.goToBattle(_loc2_.id,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,null);
            facade.sendNotification("CLOSE_MODULE");
         }
         else
         {
            facade.sendNotification("CMD_AGAIN_FIGHT",_loc2_.id);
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

