package modules.chapterRole
{
   import models.managers.ChapterRoleManager;
   import modules.BasicMediator;
   import modules.chapterRole.controller.BuyWelfareCommand;
   import modules.chapterRole.controller.GetRewardCommand;
   import modules.chapterRole.model.CRoleProxy;
   import modules.chapterRole.view.CRFaBaoAttrMediator;
   import modules.chapterRole.view.CRFaBaoSelectMediator;
   import modules.chapterRole.view.CRRewardMediator;
   import modules.chapterRole.view.CRSkillSetMediator;
   import modules.chapterRole.view.CRTaskMediator;
   import modules.chapterRole.view.CRoleMediator;
   import modules.chapterRole.view.SkillUpgradeMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ChapterRoleMediator extends BasicMediator
   {
      
      private var viewer:ChapterRoleModule;
      
      private var proxy:CRoleProxy;
      
      public function ChapterRoleMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as ChapterRoleModule;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("change",onChange);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.data.type == "propItem")
         {
            facade.sendNotification("CMD_USE_ITEM",param1.data);
         }
         else
         {
            proxy.fight(param1.data);
         }
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1.data == 0)
         {
            facade.sendNotification("OPEN_CRREWARD");
         }
         else
         {
            facade.sendNotification("OPEN_CRTASK",param1.data);
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_ITEM");
         nameList.push("UPDATE_RED");
         nameList.push("UPDATE_SWEEP");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "UPDATE_ITEM":
               if(_loc2_ is Number)
               {
                  return;
               }
               if(_loc2_ && _loc2_.give)
               {
                  if(_loc2_.give[0].subType == "chapterEnergy")
                  {
                     viewer.alert(0,"使用成功，战记能量+" + _loc2_.give[0].count);
                     viewer.updatePropPanel();
                  }
               }
               break;
            case "UPDATE_RED":
               viewer.updateRed();
               break;
            case "UPDATE_SWEEP":
               viewer.updateText();
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new CRoleProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new CRSkillSetMediator("CSKILLSET_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new CRoleMediator("CROLE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new CRRewardMediator("CRREWARD_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new CRFaBaoSelectMediator("CR_FB_SELECT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new CRFaBaoAttrMediator("CR_FB_ATTR_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SkillUpgradeMediator("SKILL_UPGRADE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new CRTaskMediator("CRTASK_MEDIATOR",viewComponent,moduleName));
         facade.registerCommand("BUY_WELFARE_CMD",BuyWelfareCommand);
         facade.registerCommand("GET_REWARD_CMD",GetRewardCommand);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btn_roleHead")
         {
            facade.sendNotification("OPEN_CROLE");
         }
         else if(param1 == "btn_fabao")
         {
            if(ChapterRoleManager.getIns().amulet)
            {
               facade.sendNotification("OPEN_CR_FB_ATTR");
            }
            else
            {
               facade.sendNotification("OPEN_CR_FB_SELECT");
            }
         }
         else if(param1 == "btn_buy")
         {
            viewer.addPropPanel();
         }
         else if(param1 == "btn_shop")
         {
            proxy.openShop(39);
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("CRoleProxy");
         facade.removeMediator("CSKILLSET_MEDIATOR");
         facade.removeMediator("CROLE_MEDIATOR");
         facade.removeMediator("CRREWARD_MEDIATOR");
         facade.removeMediator("CR_FB_SELECT_MEDIATOR");
         facade.removeMediator("CR_FB_ATTR_MEDIATOR");
         facade.removeMediator("SKILL_UPGRADE_MEDIATOR");
         facade.removeMediator("CRTASK_MEDIATOR");
         facade.removeCommand("BUY_WELFARE_CMD");
         facade.removeCommand("GET_REWARD_CMD");
      }
   }
}

