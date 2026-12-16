package modules.catchFishMonster
{
   import modules.BasicMediator;
   import modules.catchFishMonster.model.CFMProxy;
   import modules.catchFishMonster.utils.CFMConst;
   import modules.catchFishMonster.view.CFMGameMediator;
   
   public class CatchFishMonsterMediator extends BasicMediator
   {
      
      private var viewer:CatchFishMonsterModule;
      
      public function CatchFishMonsterMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as CatchFishMonsterModule;
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new CFMProxy());
         facade.registerMediator(new CFMGameMediator("CFM_GAME",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btnStart")
         {
            CFMConst.gameState = 1;
            facade.sendNotification("OPEN_CFM_GAME");
         }
         else if(param1 == "btnTry")
         {
            CFMConst.gameState = 0;
            facade.sendNotification("OPEN_CFM_GAME");
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("CFMProxy");
         facade.removeMediator("CFM_GAME");
      }
   }
}

