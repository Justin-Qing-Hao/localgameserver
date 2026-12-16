package modules.nineTower.view
{
   import com.wdcgame.engine.model.LevelConfigVO;
   import flash.display.Sprite;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.DungeonHelperVo;
   import models.vo.module.ItemVoManager;
   import modules.EventMediator;
   import modules.nineTower.NineTowerModule;
   import modules.nineTower.model.NineTowerProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class NineTower3Mediator extends EventMediator
   {
      
      private var viewer:NineTower3View = new NineTower3View();
      
      private var proxy:NineTowerProxy;
      
      public function NineTower3Mediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MidAutumnProxy") as NineTowerProxy;
         viewer.newAddEventListener("event-down",onSendMessage);
         viewer.newAddEventListener("event-click",onSweep);
      }
      
      private function onSweep(param1:MoonEvent) : void
      {
         facade.sendNotification("CMD_CREATE_MODULE",param1.data,"sweep");
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc4_:DungeonHelperVo = param1.data as DungeonHelperVo;
         var _loc2_:LevelConfigVO = ItemVoManager.getIns().getLevelConfigVo(_loc4_.id);
         var _loc3_:Boolean = Unify.playerLevel < _loc2_.needLevel;
         if(_loc3_)
         {
            viewer.alert(0,"需等级" + _loc2_.needLevel);
            return;
         }
         if(viewer.freeNum > 0)
         {
            CommandModelManager.goToBattle(_loc4_.id,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,null);
            facade.sendNotification("CLOSE_MODULE");
         }
         else
         {
            facade.sendNotification("CMD_AGAIN_FIGHT",_loc4_.id);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_NINE_3","UPDATE_SWEEP","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_NINE_3":
               NineTowerModule(container).content.addChild(viewer);
               break;
            case "UPDATE_SWEEP":
               viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.newRemoveEventListener("event-down",onSendMessage);
         viewer.newRemoveEventListener("event-click",onSweep);
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

