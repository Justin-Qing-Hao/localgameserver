package modules.demonTower
{
   import com.ywxgame.models.manager.DTManager;
   import models.configs.CommonConfig;
   import modules.BasicMediator;
   import modules.demonTower.model.DTProxy;
   import modules.demonTower.view.DTMoveMediator;
   import modules.demonTower.view.DTRewardMediator;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DemonTowerMediator extends BasicMediator
   {
      
      private var viewer:DemonTowerModule;
      
      protected var proxy:DTProxy;
      
      public function DemonTowerMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as DemonTowerModule;
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new DTProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new DTMoveMediator("DT_MOVE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new DTRewardMediator("DT_REWARD_MEDIATOR",viewComponent,moduleName));
         facade.sendNotification("OPEN_DT_MOVE");
      }
      
      override public function setInitData(param1:Object) : void
      {
         var _loc2_:int = 0;
         if(DTManager.getIns().towerIds != null)
         {
            _loc2_ = DTManager.getIns().currId;
         }
         proxy.getInfo(_loc2_);
         viewer.visible = false;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var type:int;
         var ticket:int;
         var btnName:String = param1;
         super.buttonHandler(btnName);
         if(btnName == "btnFight" || btnName == "btnRefight")
         {
            if(viewer.hasFight)
            {
               type = viewer.type;
               ticket = CommonConfig.demonTowerChallengeTicket_VIP;
               if(type == 1)
               {
                  if(Unify.checkTicket(ticket))
                  {
                     viewer.againSure(0,viewer.againTips).backFunction = function():void
                     {
                        proxy.start({"type":type});
                     };
                  }
               }
               else if(viewer.hasCount)
               {
                  proxy.start({});
               }
               else
               {
                  viewer.alert(0,"无挑战次数");
               }
            }
            else
            {
               viewer.alert(0,"战力不足");
            }
         }
         else if(btnName == "btnReward")
         {
            facade.sendNotification("OPEN_DT_REWARD");
         }
         else if(btnName == "btnAdd")
         {
            proxy.buyCount();
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_DATA");
         nameList.push("UPDATE_REWARD");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_DATA":
               viewer.setData();
               viewer.visible = true;
               break;
            case "UPDATE_REWARD":
               viewer.updateTxtRewardNum();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("DTProxy");
         facade.removeMediator("DT_MOVE_MEDIATOR");
         facade.removeMediator("DT_REWARD_MEDIATOR");
      }
   }
}

