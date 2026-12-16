package modules.gameHighJump
{
   import modules.BasicMediator;
   import modules.gameHighJump.model.GHJProxy;
   import modules.gameHighJump.view.HJGameMediator;
   import modules.gameHighJump.view.HJRankMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GameHighJumpMediator extends BasicMediator
   {
      
      private var viewer:GameHighJumpModule;
      
      private var proxy:GHJProxy;
      
      public function GameHighJumpMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as GameHighJumpModule;
         viewer.newAddEventListener("start",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(Unify.hasCdTime("cdtime",3))
         {
            return;
         }
         if(proxy.getHasEmptyBag([GHJProxy.helpVo.itemId]))
         {
            if(param1.data == 0)
            {
               proxy.start({});
            }
            else
            {
               proxy.startTicket({});
            }
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new GHJProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new HJGameMediator("GAME_HJ_GAME_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new HJRankMediator("GAME_HJ_RANK_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         switch(param1)
         {
            case "btnTextPlay":
               facade.sendNotification("OPEN_GAME_RANK",0);
               break;
            case "btnRank":
               proxy.rank(1);
               break;
            case "btnShop":
               proxy.openShop(21);
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("CLOSE_SHOW_ITEM");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_MODULE":
               removeMySelf();
               break;
            case "CLOSE_SHOW_ITEM":
               viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("BMProxy");
         facade.removeMediator("GAME_HJ_GAME_MEDIATOR");
         facade.removeMediator("GAME_HJ_RANK_MEDIATOR");
      }
   }
}

