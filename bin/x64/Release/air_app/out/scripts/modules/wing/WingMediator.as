package modules.wing
{
   import com.ywxgame.models.manager.EventManager;
   import controllers.ClickRoleHead;
   import models.EquipmentParam;
   import modules.BasicMediator;
   import modules.wing.model.WingProxy;
   import modules.wing.utils.WingConst;
   import modules.wing.view.FeatherAdvanceMediator;
   import modules.wing.view.FeatherSureMediator;
   import modules.wing.view.WashFeatherMediator;
   import modules.wing.view.WingFacdeMediator;
   import modules.wing.view.WingFeatherMediator;
   import modules.wing.view.WingSkillMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WingMediator extends BasicMediator
   {
      
      private var viewer:WingModule;
      
      private var proxy:WingProxy;
      
      public function WingMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as WingModule;
         viewer.newAddEventListener("change",onSendMessage);
         viewer.newAddEventListener("UPDATE_SELECT_WING",onSendMessage);
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("change role",onSendMessage);
         EventManager.on(WingConst.OPEN_UPDATE,openFeatherAdvance);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.type == "change")
         {
            facade.sendNotification("CLOSE_VIEW");
            if(param1.data == 1)
            {
               facade.sendNotification("OPEN_WING_FEATHER");
            }
            else if(param1.data == 2)
            {
               facade.sendNotification("OPEN_WING_FACDE");
            }
            else if(param1.data == 3)
            {
               facade.sendNotification("OPEN_WING_SKILL");
            }
         }
         else if(param1.type == "UPDATE_SELECT_WING")
         {
            facade.sendNotification("UPDATE_SELECT_WING",param1.data);
         }
         else if(param1.type == "event-click")
         {
            switch(param1.dataType)
            {
               case 2:
                  facade.sendNotification("CMD_PUT_ON_ITEM",{
                     "itemVo":param1.data.itemVo,
                     "index":ClickRoleHead.index
                  },"backpack");
                  break;
               case 3:
                  facade.sendNotification("CMD_PUT_DOWN_ITEM",{
                     "itemVo":param1.data.itemVo,
                     "index":viewer.index
                  },"backpack");
                  break;
               case 1:
                  proxy.upgrade(param1.data);
                  break;
               case 5:
                  facade.sendNotification("OPEN_WING_WASH",param1.data);
                  break;
               case 4:
                  proxy.featherUninlay(param1.data);
            }
         }
         else if(param1.type == "change role")
         {
            proxy.setWingShow({
               "show":param1.data,
               "index":ClickRoleHead.index
            });
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new WingProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new WingFeatherMediator("WING_FEATHER_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new WingFacdeMediator("WING_FACDE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new WashFeatherMediator("WING_WASH_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new WingSkillMediator("WING_SKILL_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new FeatherSureMediator("WING_SURE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new FeatherAdvanceMediator("FEATHER_ADVANCE_MEDIATOR",viewComponent,moduleName));
         setTwoHead();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_WING","UPDATE_INLAY","UPDATE_ITEM","UPDATE_ROLE_HEAD","UPDATE_FEATHER","CLOSE_WASH","UPDATE_FACADE","UPDATE_DISCARD",undefined,"CMD_CHANGE_EQUIP",WingConst.CHANGE_WING_FACADE,"UPDATE_ADVANCE","UPDATE_SKILL",WingConst.UPDATE_SKILL_UP_DOWN];
      }
      
      private function openFeatherAdvance(param1:Object) : void
      {
         facade.sendNotification("OPEN_FEATHER_ADVANCE",param1);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         switch(param1.getName())
         {
            case "UPDATE_WING":
            case "UPDATE_INLAY":
            case "UPDATE_ITEM":
               _loc2_ = param1.getBody();
               if(_loc2_)
               {
                  viewer.update(_loc2_);
               }
               break;
            case "UPDATE_ROLE_HEAD":
               viewer.updateRole();
               break;
            case "UPDATE_FEATHER":
               viewer.updateFeather(param1.getBody());
               break;
            case "CLOSE_WASH":
               viewer.updateAttrPanelFeather();
               break;
            case "UPDATE_FACADE":
               viewer.updateRole();
               break;
            case "UPDATE_DISCARD":
               viewer.updateYuZhi();
               break;
            case "CMD_CHANGE_EQUIP":
               viewer.updateEquipment(param1.getBody() as EquipmentParam);
               break;
            case WingConst.CHANGE_WING_FACADE:
               viewer.changeWingFacade(param1.getBody());
               break;
            case "UPDATE_ADVANCE":
               viewer.updateAdvance(param1.getBody());
               break;
            case "UPDATE_SKILL":
               viewer.updateSkillIcon();
               break;
            case WingConst.UPDATE_SKILL_UP_DOWN:
               viewer.updateWingSkill();
         }
      }
      
      override public function onRemove() : void
      {
         EventManager.off(WingConst.OPEN_UPDATE,openFeatherAdvance);
         viewer.newRemoveEventListener("change",onSendMessage);
         viewer.newRemoveEventListener("UPDATE_SELECT_WING",onSendMessage);
         viewer.newRemoveEventListener("event-click",onSendMessage);
         viewer.newRemoveEventListener("change role",onSendMessage);
         facade.removeProxy("WingProxy");
         facade.removeMediator("WING_FEATHER_MEDIATOR");
         facade.removeMediator("WING_FACDE_MEDIATOR");
         facade.removeMediator("WING_WASH_MEDIATOR");
         facade.removeMediator("WING_SURE_MEDIATOR");
         facade.removeMediator("WING_SKILL_MEDIATOR");
         facade.removeMediator("FEATHER_ADVANCE_MEDIATOR");
         super.onRemove();
      }
   }
}

