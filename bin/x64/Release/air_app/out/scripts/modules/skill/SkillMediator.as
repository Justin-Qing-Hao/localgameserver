package modules.skill
{
   import modules.BasicMediator;
   import modules.skill.model.SkillChangeProxy;
   import modules.skill.view.ChangeJobMediator;
   import modules.skill.view.MainSkillMediator;
   import modules.skill.view.SkillUpgradeMediator;
   import modules.skill.view.SpecialSkillMediator;
   import modules.skill.view.UpgradeJob2Mediator;
   import modules.tool.model.ToolProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SkillMediator extends BasicMediator
   {
      
      private var viewer:SkillModule;
      
      private var proxy:SkillChangeProxy;
      
      public function SkillMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as SkillModule;
         viewer.newAddEventListener("change",onChange);
      }
      
      override protected function renderComplete() : void
      {
         super.renderComplete();
         checkIsLight();
      }
      
      private function checkIsLight() : void
      {
         var _loc1_:ToolProxy = facade.retrieveProxy("ToolProxy") as ToolProxy;
         if(_loc1_.checkChangeJob)
         {
            viewer.addEffect("btn_zz");
         }
         else
         {
            viewer.removeEffect("btn_zz");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         nameList.push("UPDATE_LIGHT_EFFECT");
         return nameList;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_LIGHT_EFFECT" === _loc2_)
         {
            checkIsLight();
         }
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1.data == 0)
         {
            facade.sendNotification("OPEN_MAIN_SKILL_MEDIATOR");
         }
         else
         {
            facade.sendNotification("OPEN_SPECIAL_SKILL_MEDIATOR");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new SkillChangeProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new MainSkillMediator("MAIN_SKILL_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SpecialSkillMediator("SPECIAL_SKILL_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ChangeJobMediator("CHANGE_JOB_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SkillUpgradeMediator("SKILL_UPGRADE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new UpgradeJob2Mediator("UPGRADE_JOB2_MEDIATOR",viewComponent,moduleName));
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         setTwoHead();
         if(initData.localData)
         {
            if(initData.localData.hasOwnProperty("id"))
            {
               if(initData.localData.id == 101013002)
               {
                  facade.sendNotification("OPEN_CHANGE_JOB_MEDIATOR");
               }
            }
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btn_ajsz")
         {
            facade.sendNotification("CLOSE_MODULE");
            facade.sendNotification("CMD_CREATE_MODULE",null,"keyboardSet");
         }
         else if(param1 == "btn_zz")
         {
            facade.sendNotification("OPEN_CHANGE_JOB_MEDIATOR");
         }
         else if(param1 == "btn_wcs")
         {
            proxy.removeSkill(null);
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("SkillChangeProxy");
         facade.removeMediator("MAIN_SKILL_MEDIATOR");
         facade.removeMediator("SPECIAL_SKILL_MEDIATOR");
         facade.removeMediator("CHANGE_JOB_MEDIATOR");
         facade.removeMediator("SKILL_UPGRADE_MEDIATOR");
         facade.removeMediator("UPGRADE_JOB2_MEDIATOR");
      }
   }
}

