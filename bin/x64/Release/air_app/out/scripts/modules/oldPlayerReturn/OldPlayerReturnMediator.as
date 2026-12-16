package modules.oldPlayerReturn
{
   import modules.BasicMediator;
   import modules.oldPlayerReturn.model.OldPlayerReturnProxy;
   import modules.oldPlayerReturn.view.OPRRewardMediator;
   import modules.oldPlayerReturn.view.OPRShopRewardMediator;
   
   public class OldPlayerReturnMediator extends BasicMediator
   {
      
      private var viewer:OldPlayerReturnModule;
      
      public function OldPlayerReturnMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as OldPlayerReturnModule;
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         if(param1.localData == 0)
         {
            facade.sendNotification("OPEN_OPR_REWARD");
         }
         else
         {
            facade.sendNotification("OPEN_OPR_SHOP_REWARD");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new OldPlayerReturnProxy());
         facade.registerMediator(new OPRShopRewardMediator("OPR_SHOP_REWARD_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new OPRRewardMediator("OPR_REWARD_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("OldPlayerReturnProxy");
         facade.removeMediator("OPR_SHOP_REWARD_MEDIATOR");
         facade.removeMediator("OPR_REWARD_MEDIATOR");
      }
   }
}

