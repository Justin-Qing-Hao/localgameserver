package modules.arena
{
   import flash.events.MouseEvent;
   import flash.utils.setTimeout;
   import modules.BasicMediator;
   import modules.arena.controller.ArenaRewardCmd;
   import modules.arena.controller.SelectPlayerCmd;
   import modules.arena.model.ArenaProxy;
   import modules.arena.view.ArenaApplyMediator;
   import modules.arena.view.ArenaFindNumberMediator;
   import modules.arena.view.ArenaHomeMediator;
   import modules.arena.view.ArenaRankMediator;
   import modules.arena.view.ArenaReportMediator;
   import modules.sweep.view.MiniSweepMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ArenaMediator extends BasicMediator
   {
      
      protected var viewer:ArenaModule;
      
      protected var proxy:ArenaProxy;
      
      public function ArenaMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         initViewer();
      }
      
      protected function initViewer() : void
      {
         viewer = viewComponent as ArenaModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      override protected function renderComplete() : void
      {
         super.renderComplete();
         this.setButton();
         proxy.getHome({});
      }
      
      protected function setButton() : void
      {
         viewer.btnGet.addEventListener("click",onClick);
         viewer.btnRefresh.addEventListener("click",onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget == viewer.btnGet)
         {
            proxy.getReward({});
         }
         else if(param1.currentTarget == viewer.btnRefresh)
         {
            proxy.updateFight({});
         }
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         switch(param1.data)
         {
            case 0:
               facade.sendNotification("OPEN_ARENA_HOME");
               break;
            case 1:
               facade.sendNotification("OPEN_ARENA_RANK");
               break;
            case 2:
               facade.sendNotification("OPEN_ARENA_APPLY");
               break;
            case 3:
               facade.sendNotification("OPEN_ARENA_REPORT");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new ArenaProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new ArenaRankMediator("ARENA_RANK_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ArenaApplyMediator("ARENA_APPLY_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ArenaHomeMediator("ARENA_HOME_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ArenaReportMediator("ARENA_REPORT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ArenaFindNumberMediator("ARENA_FIND_MEDIATOR",viewComponent,moduleName));
         facade.registerCommand("CMD_ARENA_REWARD",ArenaRewardCmd);
         facade.registerCommand("CMD_SELECT_PLAYER",SelectPlayerCmd);
         initSweepMediator();
      }
      
      protected function initSweepMediator() : void
      {
         setTimeout(function():void
         {
            facade.registerMediator(new MiniSweepMediator("MED_MINI_SWEEP",viewer.getMc("sweepPanel"),moduleName));
         },100);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btnShop")
         {
            facade.sendNotification("CMD_CREATE_MODULE",{"type":shopType},"shop");
         }
      }
      
      protected function get shopType() : int
      {
         return 4;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_ARENA_MYINFO":
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_REWARD":
               viewer.updateReward();
               viewer.updateMoney(int(param1.getBody()));
               break;
            case "REMOVE_DATA":
               viewer.updateApply();
               break;
            case "UPDATE_SHOP":
               viewer.updateMoney(0);
               break;
            case "UPDATE_SWEEP":
               viewer.updateMoney(0);
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_ARENA_MYINFO","UPDATE_REWARD");
         nameList.push("REMOVE_DATA");
         nameList.push("UPDATE_SHOP");
         nameList.push("UPDATE_SWEEP");
      }
      
      override public function onRemove() : void
      {
         viewer.btnGet.removeEventListener("click",onClick);
         viewer.btnRefresh.removeEventListener("click",onClick);
         facade.removeProxy("ArenaProxy");
         facade.removeMediator("ARENA_RANK_MEDIATOR");
         facade.removeMediator("ARENA_APPLY_MEDIATOR");
         facade.removeMediator("ARENA_HOME_MEDIATOR");
         facade.removeMediator("ARENA_REPORT_MEDIATOR");
         facade.removeMediator("ARENA_FIND_MEDIATOR");
         facade.removeMediator("ARENA_LAYOUT_MEDIATOR");
         facade.removeMediator("MED_MINI_SWEEP");
      }
   }
}

