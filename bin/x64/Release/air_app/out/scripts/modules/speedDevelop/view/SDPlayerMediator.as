package modules.speedDevelop.view
{
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.JudgmentManager;
   import flash.display.Sprite;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import modules.EventMediator;
   import modules.speedDevelop.model.SDProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SDPlayerMediator extends EventMediator
   {
      
      private var viewer:SDPlayerView = new SDPlayerView();
      
      private var proxy:SDProxy;
      
      private var data:Object;
      
      public function SDPlayerMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("SDProxy") as SDProxy;
         viewer.goFightHandler = goFightHandler;
         viewer.goShopHandler = goShopHandler;
      }
      
      protected function goShopHandler(param1:int) : void
      {
         facade.sendNotification("CMD_CREATE_MODULE",{"type":param1},"shop");
      }
      
      protected function goFightHandler(param1:Object) : void
      {
         this.data = param1;
         if(JudgmentManager.getIns().hasEmptyBagNumByLevelId(param1.id))
         {
            toEnter();
         }
      }
      
      protected function closeHandler() : void
      {
         proxy.closeModule("speedDevelop");
      }
      
      private function toEnter() : void
      {
         if(FightPowerManager.getIns().checkFightPowerById(data.id))
         {
            if(data.remain > 0)
            {
               closeHandler();
               ModelManager.getCanIn(data.id,onGetCanIn);
            }
            else
            {
               facade.sendNotification("CMD_AGAIN_FIGHT",data.id);
            }
         }
      }
      
      private function onGetCanIn(param1:Object) : void
      {
         if(param1.code == 200)
         {
            CommandModelManager.goToBattle(data.id,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,null);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SD_PLAYER","SD_CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "SD_CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_SD_PLAYER":
               viewer.update(param1.getBody());
               container.addChild(viewer);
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

