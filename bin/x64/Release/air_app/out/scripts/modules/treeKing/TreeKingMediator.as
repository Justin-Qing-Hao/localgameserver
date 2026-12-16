package modules.treeKing
{
   import modules.BasicMediator;
   import modules.treeKing.model.TreeKingProxy;
   import modules.treeKing.view.TKCommonMediator;
   import modules.treeKing.view.TKDifficultyMediator;
   import org.moon.event.MoonEvent;
   
   public class TreeKingMediator extends BasicMediator
   {
      
      private var viewer:TreeKingModule;
      
      public function TreeKingMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as TreeKingModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1.data == 0)
         {
            facade.sendNotification("OPEN_COMMON");
         }
         else
         {
            facade.sendNotification("OPEN_DICFFICTY");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new TreeKingProxy());
         facade.registerMediator(new TKCommonMediator("COMMON_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new TKDifficultyMediator("DICFFICTY_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("MidAutumnProxy");
         facade.removeMediator("COMMON_MEDIATOR");
         facade.removeMediator("DICFFICTY_MEDIATOR");
      }
   }
}

