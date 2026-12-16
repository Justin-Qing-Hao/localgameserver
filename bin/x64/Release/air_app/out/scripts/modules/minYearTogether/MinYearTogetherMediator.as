package modules.minYearTogether
{
   import modules.BasicMediator;
   import modules.minYearTogether.model.MYTProxy;
   import modules.minYearTogether.view.MYTCardMediator;
   import modules.minYearTogether.view.MYTFontMediator;
   import modules.minYearTogether.view.MYTGiftMediator;
   import modules.minYearTogether.view.MYTGmFightMediator;
   import modules.minYearTogether.view.MYTShopMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MinYearTogetherMediator extends BasicMediator
   {
      
      private var viewer:MinYearTogetherModule;
      
      public function MinYearTogetherMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as MinYearTogetherModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         switch(param1.data)
         {
            case 0:
               facade.sendNotification("OPEN_MYT_CARD");
               break;
            case 1:
               facade.sendNotification("OPEN_MYT_GIFT");
               break;
            case 2:
               facade.sendNotification("OPEN_MYT_GM");
               break;
            case 3:
               facade.sendNotification("OPEN_MYT_FONT");
               break;
            case 4:
               facade.sendNotification("OPEN_MYT_SHOP");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new MYTProxy());
         facade.registerMediator(new MYTCardMediator("MED_MYT_CARD",viewComponent.container,moduleName));
         facade.registerMediator(new MYTGiftMediator("MED_MYT_GIFT",viewComponent.container,moduleName));
         facade.registerMediator(new MYTGmFightMediator("MED_MYT_GM",viewComponent.container,moduleName));
         facade.registerMediator(new MYTFontMediator("MED_MYT_FONT",viewComponent.container,moduleName));
         facade.registerMediator(new MYTShopMediator("MED_MYT_SHOP",viewComponent.container,moduleName));
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_MONEY");
         nameList.push("UPDATE_ITEM");
         nameList.push("UPDATE_RED");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_MONEY":
            case "UPDATE_ITEM":
            case "UPDATE_RED":
               break;
            default:
               return;
         }
         viewer.updateRedPoint();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btnShop")
         {
            Unify.openModule("shop",7);
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("MYTProxy");
         facade.removeMediator("MED_MYT_CARD");
         facade.removeMediator("MED_MYT_GIFT");
         facade.removeMediator("MED_MYT_GM");
         facade.removeMediator("MED_MYT_FONT");
         facade.removeMediator("MED_MYT_SHOP");
      }
   }
}

