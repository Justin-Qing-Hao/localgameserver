package modules.activityAlone
{
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.JudgmentManager;
   import localfix.LocalActivityUI;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import modules.BasicMediator;
   import modules.activityAlone.model.ActivityAloneProxy;
   
   public class ActivityAloneMediator extends BasicMediator
   {
      
      private var viewer:ActivityAloneModule;
      
      private var proxy:ActivityAloneProxy;
      
      private var data:Object;
      
      public function ActivityAloneMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         proxy = new ActivityAloneProxy();
         facade.registerProxy(proxy);
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         viewer = viewComponent as ActivityAloneModule;
         viewer.loginBasic.closeHandler = closeHandler;
         viewer.loginBasic.goFightHandler = goFightHandler;
         viewer.loginBasic.goShopHandler = goShopHandler;
         viewer.loginBasic.goStoveHandler = goStoveHandler;
      }
      
      protected function closeHandler() : void
      {
         this.removeMySelf();
      }
      
      protected function goShopHandler(param1:int) : void
      {
         facade.sendNotification("CMD_CREATE_MODULE",{"type":param1},"shop");
      }
      
      protected function goStoveHandler(param1:int) : void
      {
         facade.sendNotification("CMD_CREATE_MODULE",param1,"stove");
      }
      
      protected function goFightHandler(param1:Object) : void
      {
         this.data = param1;
         if(JudgmentManager.getIns().hasEmptyBagNumByLevelId(param1.id))
         {
            toEnter();
         }
      }
      
      private function toEnter() : void
      {
         if(LocalActivityUI.start(data.id,closeHandler))
         {
            return;
         }
         if(FightPowerManager.getIns().checkFightPowerById(data.id))
         {
            if(data.remain > 0)
            {
               closeHandler();
               ModelManager.getCanIn(data.id,onGetCanIn);
            }
            else
            {
               facade.sendNotification("CMD_AGAIN_FIGHT",data.id,viewer.loginBasic.rePlayType);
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
         facade.removeProxy("RechargeProxy");
      }
   }
}

