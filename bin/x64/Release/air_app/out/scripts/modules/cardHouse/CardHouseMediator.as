package modules.cardHouse
{
   import com.ywxgame.models.manager.CardHouseManager;
   import modules.BasicMediator;
   import modules.cardHouse.model.CardHouseProxy;
   import modules.cardHouse.view.CHShopMediator;
   import modules.cardHouse.view.MapMediator;
   import modules.cardHouse.view.MyBattleMediator;
   import modules.cardHouse.view.MyCardMediator;
   import modules.cardHouse.view.ReleaseMediator;
   import org.moon.event.MoonEvent;
   
   public class CardHouseMediator extends BasicMediator
   {
      
      private var viewer:CardHouseModule;
      
      public function CardHouseMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         CardHouseManager.getIns().initCardData();
         viewer = param2 as CardHouseModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         switch(param1.data)
         {
            case 0:
               facade.sendNotification("OPEN_MY_BATTLE");
               break;
            case 1:
               facade.sendNotification("OPEN_MY_CARD");
               break;
            case 2:
               facade.sendNotification("OPEN_MAP");
               break;
            case 3:
               facade.sendNotification("OPEN_RELEASE");
               break;
            case 4:
               facade.sendNotification("OPEN_SHOP");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         var _loc1_:CardHouseProxy = new CardHouseProxy();
         facade.registerProxy(_loc1_);
         facade.registerMediator(new MyBattleMediator("MY_BATTLE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new MyCardMediator("MY_CARD_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new MapMediator("MAP_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ReleaseMediator("RELEASE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new CHShopMediator("SHOP_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("CardHouseProxy");
         facade.removeMediator("MY_BATTLE_MEDIATOR");
         facade.removeMediator("MY_CARD_MEDIATOR");
         facade.removeMediator("MAP_MEDIATOR");
         facade.removeMediator("RELEASE_MEDIATOR");
         facade.removeMediator("SHOP_MEDIATOR");
      }
   }
}

