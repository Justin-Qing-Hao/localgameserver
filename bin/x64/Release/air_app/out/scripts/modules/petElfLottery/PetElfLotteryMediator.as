package modules.petElfLottery
{
   import modules.BasicMediator;
   import modules.petElfLottery.model.PELProxy;
   import modules.petElfLottery.view.BatchMediator;
   import modules.petElfLottery.view.PELLotteryMediator;
   import modules.petElfLottery.view.PELRewardMediator;
   import modules.petElfLottery.view.PELSelectMediator;
   
   public class PetElfLotteryMediator extends BasicMediator
   {
      
      private var viewer:PetElfLotteryModule;
      
      public function PetElfLotteryMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as PetElfLotteryModule;
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new PELProxy());
         facade.registerMediator(new PELSelectMediator("PEL_SELECT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PELLotteryMediator("PEL_LOTTERY_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PELRewardMediator("PEL_REWARD_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new BatchMediator("BATCH_MEDIATOR",viewComponent,moduleName));
         facade.sendNotification("OPEN_PEL_LOTTERY",0);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("PELProxy");
         facade.removeMediator("PEL_SELECT_MEDIATOR");
         facade.removeMediator("PEL_LOTTERY_MEDIATOR");
         facade.removeMediator("PEL_REWARD_MEDIATOR");
         facade.removeMediator("BATCH_MEDIATOR");
      }
   }
}

