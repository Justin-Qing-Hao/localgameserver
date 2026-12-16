package modules.growth
{
   import localfix.LocalGrowthUI;
   import modules.BasicMediator;
   import modules.growth.model.GrowthProxy;
   import modules.growth.view.GrowthActiveMediator;
   import modules.growth.view.GrowthGetRewardMediator;
   import modules.growth.view.GrowthStrongMediator;
   import modules.growth.view.hankbook.HandBookMediator;
   import org.moon.event.MoonEvent;
   
   public class GrowthMediator extends BasicMediator
   {
      
      private var viewer:GrowthModule;
      
      public function GrowthMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as GrowthModule;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         if(LocalGrowthUI.open(this.viewer,param1.data))
         {
            return;
         }
         facade.sendNotification("CLOSE_VIEW");
         switch(param1.data)
         {
            case 0:
               facade.sendNotification("OPEN_GROWTH_ACTIVE_MEDIATOR");
               break;
            case 1:
               facade.sendNotification("OPEN_GROWTH_STRONG_MEDIATOR");
               break;
            case 2:
               facade.sendNotification("OPEN_HAND_BOOK_MEDIATOR");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new GrowthProxy("RefineProxy"));
         facade.registerMediator(new GrowthStrongMediator("GROWTH_STRONG_MEDIATOR",viewComponent,moduleName));
         if(!LocalGrowthUI.isLocal())
         {
            facade.registerMediator(new GrowthActiveMediator("GROWTH_ACTIVE_MEDIATOR",viewComponent,moduleName));
            facade.registerMediator(new GrowthGetRewardMediator("GET_REWARD_MEDIATOR",viewComponent,moduleName));
         }
         facade.registerMediator(new HandBookMediator("HAND_BOOK_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         LocalGrowthUI.detach();
         facade.removeProxy("RefineProxy");
         facade.removeMediator("GROWTH_STRONG_MEDIATOR");
         facade.removeMediator("GROWTH_ACTIVE_MEDIATOR");
         facade.removeMediator("GET_REWARD_MEDIATOR");
         facade.removeMediator("HAND_BOOK_MEDIATOR");
      }
   }
}

