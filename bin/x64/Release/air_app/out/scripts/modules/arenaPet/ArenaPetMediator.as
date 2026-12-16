package modules.arenaPet
{
   import flash.events.MouseEvent;
   import modules.arena.ArenaMediator;
   import modules.arena.controller.ArenaRewardCmd;
   import modules.arena.model.ArenaProxy;
   import modules.arena.view.ArenaApplyMediator;
   import modules.arena.view.ArenaFindNumberMediator;
   import modules.arena.view.ArenaReportMediator;
   import modules.arenaPet.view.ArenaHomePetMediator;
   import modules.arenaPet.view.ArenaLayoutMediator;
   import modules.arenaPet.view.ArenaRankPetMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ArenaPetMediator extends ArenaMediator
   {
      
      private var isOpenLayout:Boolean;
      
      public function ArenaPetMediator(param1:String = null, param2:Object = null)
      {
         ArenaPetModule;
         super(param1,param2);
      }
      
      override protected function initViewer() : void
      {
         viewer = viewComponent as ArenaPetModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      override protected function setButton() : void
      {
         super.setButton();
         ArenaPetModule(viewer).btnLayout.addEventListener("click",onClick);
      }
      
      override protected function get shopType() : int
      {
         return 9;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.currentTarget == ArenaPetModule(viewer).btnLayout)
         {
            facade.sendNotification("OPEN_ARENA_LAYOUT");
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         if(param1.localData == "layout")
         {
            viewer.getMainPanel().visible = false;
            isOpenLayout = true;
            facade.sendNotification("OPEN_ARENA_LAYOUT");
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_TEAM":
               ArenaPetModule(viewer).setPetHead();
               break;
            case "CLOSE_ARENA_LAYOUT":
               if(isOpenLayout)
               {
                  removeMySelf();
               }
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_TEAM");
         nameList.push("CLOSE_ARENA_LAYOUT");
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new ArenaProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new ArenaRankPetMediator("ARENA_RANK_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ArenaHomePetMediator("ARENA_HOME_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ArenaLayoutMediator("ARENA_LAYOUT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ArenaApplyMediator("ARENA_APPLY_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ArenaReportMediator("ARENA_REPORT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ArenaFindNumberMediator("ARENA_FIND_MEDIATOR",viewComponent,moduleName));
         facade.registerCommand("CMD_ARENA_REWARD",ArenaRewardCmd);
         initSweepMediator();
      }
   }
}

