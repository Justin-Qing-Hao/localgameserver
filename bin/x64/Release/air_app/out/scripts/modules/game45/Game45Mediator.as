package modules.game45
{
   import modules.BasicMediator;
   import modules.game45.controller.ShowWinLoseCmd;
   import modules.game45.model.Game45Proxy;
   import modules.game45.view.GameAnswerMediator;
   import modules.game45.view.GameControlMediator;
   import modules.game45.view.GameTaskMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class Game45Mediator extends BasicMediator
   {
      
      private var viewer:Game45Module;
      
      private var proxy:Game45Proxy;
      
      public function Game45Mediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as Game45Module;
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new Game45Proxy();
         facade.registerProxy(proxy);
         facade.registerCommand("CMD_ShowWinLoseCmd",ShowWinLoseCmd);
         facade.registerMediator(new GameControlMediator("GAME_CONTROL",viewComponent,moduleName));
         facade.registerMediator(new GameAnswerMediator("GAME_ANSWER_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new GameTaskMediator("GAME_TASK_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btnStart")
         {
            facade.sendNotification("OPEN_GAME_CONTROL");
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         param1.getName();
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("Game45Proxy");
         facade.removeMediator("GAME_CONTROL");
         facade.removeMediator("GAME_ANSWER_MEDIATOR");
         facade.removeMediator("GAME_TASK_MEDIATOR");
      }
   }
}

