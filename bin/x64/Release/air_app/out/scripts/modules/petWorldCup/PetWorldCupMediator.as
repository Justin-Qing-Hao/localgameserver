package modules.petWorldCup
{
   import com.ywxgame.models.manager.PwcManager;
   import modules.BasicMediator;
   import modules.petWorldCup.model.PetWorldCupProxy;
   import modules.petWorldCup.view.PwcGuessMediator;
   import modules.petWorldCup.view.PwcLayoutMediator;
   import modules.petWorldCup.view.PwcPkAreaMediator;
   import modules.petWorldCup.view.PwcPkFinalMediator;
   import modules.petWorldCup.view.PwcRankMediator;
   import modules.petWorldCup.view.PwcReportMediator;
   import modules.petWorldCup.view.PwcRuleMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetWorldCupMediator extends BasicMediator
   {
      
      private var viewer:PetWorldCupModule;
      
      private var proxy:PetWorldCupProxy;
      
      public function PetWorldCupMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as PetWorldCupModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_PWC_VIEW");
         PwcManager.getIns().selectArea = 0;
         switch(param1.data)
         {
            case 0:
               facade.sendNotification("OPEN_PWC_PKFINAL");
               break;
            case 1:
               facade.sendNotification("OPEN_PWC_PKAREA");
               break;
            case 2:
               facade.sendNotification("OPEN_PWC_RULE");
               break;
            case 3:
               facade.sendNotification("OPEN_PWC_RANK");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new PetWorldCupProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new PwcPkFinalMediator("PWC_PKFINAL_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PwcPkAreaMediator("PWC_PKAREA_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PwcRankMediator("PWC_RANK_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PwcRuleMediator("PWC_RULE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PwcLayoutMediator("PWC_MEDIATOR_LAYOUT",viewComponent,moduleName));
         facade.registerMediator(new PwcReportMediator("PWC_MEDIATOR_REPORT",viewComponent,moduleName));
         facade.registerMediator(new PwcGuessMediator("PWC_MEDIATOR_GUESS",viewComponent,moduleName));
         proxy.getConfig({});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btn_shop")
         {
            proxy.openShop(36);
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("OPEN_AREA");
         nameList.push("SHOW_PET_WORLD");
         nameList.push("HIDE_PET_WORLD");
         nameList.push("INIT_CONFIG");
         nameList.push("UPDATE_MONEY");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "INIT_CONFIG":
               viewer.initConfig();
               break;
            case "OPEN_AREA":
               viewer.setTabbar(1);
               break;
            case "SHOW_PET_WORLD":
               viewer.visible = true;
               break;
            case "HIDE_PET_WORLD":
               viewer.visible = false;
               break;
            case "UPDATE_MONEY":
               viewer.updateMoney();
         }
      }
      
      override public function onRemove() : void
      {
         PwcManager.getIns().removeData();
         facade.removeProxy("PetWorldCupProxy");
         facade.removeMediator("PWC_PKFINAL_MEDIATOR");
         facade.removeMediator("PWC_PKAREA_MEDIATOR");
         facade.removeMediator("PWC_RANK_MEDIATOR");
         facade.removeMediator("PWC_RULE_MEDIATOR");
         facade.removeMediator("PWC_MEDIATOR_LAYOUT");
         facade.removeMediator("PWC_MEDIATOR_REPORT");
         facade.removeMediator("PWC_MEDIATOR_GUESS");
      }
   }
}

