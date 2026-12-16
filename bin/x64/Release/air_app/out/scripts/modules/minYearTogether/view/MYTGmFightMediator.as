package modules.minYearTogether.view
{
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.JudgmentManager;
   import flash.display.Sprite;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import modules.EventMediator;
   import modules.minYearTogether.model.MYTProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MYTGmFightMediator extends EventMediator
   {
      
      private var viewer:MYTGmFightView = new MYTGmFightView();
      
      private var proxy:MYTProxy;
      
      private var data:Object;
      
      public function MYTGmFightMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MYTProxy") as MYTProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnShop")
         {
            Unify.openModule("shop",7);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MYT_GM","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_MYT_GM":
               container.addChild(viewer);
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.data = param1.data;
         if(JudgmentManager.getIns().hasEmptyBagNumByLevelId(data.id))
         {
            toEnter();
         }
      }
      
      private function toEnter() : void
      {
         if(FightPowerManager.getIns().checkFightPowerById(data.id))
         {
            if(data.remain > 0)
            {
               ModelManager.getCanIn(data.id,onGetCanIn);
            }
            else
            {
               facade.sendNotification("CMD_AGAIN_FIGHT",data.id,"fromGMRePlay");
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
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

