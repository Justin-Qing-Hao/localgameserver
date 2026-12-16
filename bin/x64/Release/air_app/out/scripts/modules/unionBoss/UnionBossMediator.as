package modules.unionBoss
{
   import com.ywxgame.models.manager.UnionManager;
   import models.managers.DateModelManager;
   import modules.BasicMediator;
   import modules.unionBoss.controller.SelectPlayerCmd;
   import modules.unionBoss.model.UnionBossProxy;
   import modules.unionBoss.view.UnBossLogMediator;
   import modules.unionBoss.view.UnBossRankMediator;
   import modules.unionBoss.view.UnBossSetTimeMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionBossMediator extends BasicMediator
   {
      
      private var viewer:UnionBossModule;
      
      private var proxy:UnionBossProxy;
      
      public function UnionBossMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as UnionBossModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         switch(e.data)
         {
            case 0:
               if(DateModelManager.getIns().week == 0)
               {
                  viewer.alert(0,"九灵元圣还在疗伤，请英雄下周再来挑战。");
                  return;
               }
               if(UnionManager.getIns().jobFmzUp)
               {
                  facade.sendNotification("OPEN_TIME");
               }
               else
               {
                  viewer.alert(358);
               }
               break;
            case 1:
               if(DateModelManager.getIns().week == 0)
               {
                  viewer.alert(0,"九灵元圣还在疗伤，请英雄下周再来挑战。");
                  return;
               }
               proxy.apply({});
               break;
            case 2:
               if(!viewer.hasEnoughMan)
               {
                  viewer.alert(0,"人数不足");
                  return;
               }
               proxy.readyFight();
               break;
            case 3:
               if(!viewer.hasEnoughMan)
               {
                  viewer.alert(0,"人数不足");
                  return;
               }
               viewer.againSure(354).backFunction = (function():*
               {
                  var back:Function;
                  return back = function():void
                  {
                     if(Unify.hasP2)
                     {
                        facade.sendNotification("CMD_SELECT_PLAYER",{"backFun":proxy.goFight});
                     }
                     else
                     {
                        proxy.goFight({"pNum":0});
                     }
                  };
               })();
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new UnionBossProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new UnBossSetTimeMediator("TIME_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new UnBossRankMediator("RANK_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new UnBossLogMediator("LOG_MEDIATOR",viewComponent,moduleName));
         facade.registerCommand("CMD_SELECT_PLAYER",SelectPlayerCmd);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_UNBOSS_DATA" === _loc2_)
         {
            viewer.update();
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_UNBOSS_DATA");
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var btnName:String = param1;
         super.buttonHandler(btnName);
         if(btnName == "btn_rank")
         {
            facade.sendNotification("OPEN_RANK");
         }
         else if(btnName == "btn_log")
         {
            facade.sendNotification("OPEN_LOG");
         }
         else if(btnName == "btn_add")
         {
            proxy.againSure(0,Unify.tip(835,[viewer.remain,viewer.money])).backFunction = function():void
            {
               proxy.applyTicket({});
            };
         }
      }
      
      override public function onRemove() : void
      {
         facade.sendNotification("UPDATE_MONEY");
         facade.removeProxy("UnionBossProxy");
         facade.removeMediator("TIME_MEDIATOR");
         facade.removeMediator("RANK_MEDIATOR");
         facade.removeMediator("LOG_MEDIATOR");
         facade.removeCommand("CMD_SELECT_PLAYER");
      }
   }
}

