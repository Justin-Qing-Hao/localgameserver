package modules.magicWeapon
{
   import modules.BasicMediator;
   import modules.magicWeapon.model.MagicWeaponProxy;
   import modules.magicWeapon.view.MagicAttributeMediator;
   import modules.magicWeapon.view.MagicContentMediator;
   import modules.magicWeapon.view.MagicResetSelectMediator;
   import modules.magicWeapon.view.MagicRuneMediator;
   import modules.magicWeapon.view.MagicStrongMediator;
   import modules.magicWeapon.view.MagicTwoSureMediator;
   import modules.magicWeapon.view.wash.RuneInheritMediator;
   import modules.magicWeapon.view.wash.RuneSureWashMediator;
   import modules.magicWeapon.view.wash.RuneWashMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MagicWeaponMediator extends BasicMediator
   {
      
      private var viewer:MagicWeaponModule;
      
      private var proxy:MagicWeaponProxy;
      
      public function MagicWeaponMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as MagicWeaponModule;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.type == "event-click")
         {
            facade.sendNotification("UPDATE_DATA",param1.data);
         }
         else if(param1.type == "change")
         {
            facade.sendNotification("CLOSE_VIEW");
            if(param1.data == 0)
            {
               facade.sendNotification("OPEN_ATTRIBUTE");
            }
            else
            {
               facade.sendNotification("OPEN_RUNE");
            }
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new MagicWeaponProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new MagicContentMediator("MAGIC_CONTENT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new MagicAttributeMediator("MAGIC_ATTRIBUTE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new MagicTwoSureMediator("MAGIC_TWO_SURE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new MagicResetSelectMediator("MAGIC_RESET_SELECT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new MagicRuneMediator("MAGIC_RUNE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new RuneWashMediator("WASH_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new RuneSureWashMediator("WASH_SURE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new RuneInheritMediator("INHERIT_RUNE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new MagicStrongMediator("MAGIC_STRONG_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_ROLE_HEAD","UPDATE_ITEMVO","UPDATE_STRONG_VALUE");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_ROLE_HEAD":
               viewer.setInitData(proxy.data);
               break;
            case "UPDATE_ITEMVO":
               viewer.updateItemVo(param1.getBody());
               break;
            case "UPDATE_STRONG_VALUE":
               viewer.updateSrValue(param1.getBody());
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function setInitData(param1:Object) : void
      {
         viewer.setInitData(proxy.data);
         setTwoHead();
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("MagicWeaponProxy");
         facade.removeMediator("MAGIC_CONTENT_MEDIATOR");
         facade.removeMediator("MAGIC_ATTRIBUTE_MEDIATOR");
         facade.removeMediator("MAGIC_TWO_SURE_MEDIATOR");
         facade.removeMediator("MAGIC_RESET_SELECT_MEDIATOR");
         facade.removeMediator("MAGIC_RUNE_MEDIATOR");
         facade.removeMediator("WASH_MEDIATOR");
         facade.removeMediator("WASH_SURE_MEDIATOR");
         facade.removeMediator("INHERIT_RUNE_MEDIATOR");
         facade.removeMediator("MAGIC_STRONG_MEDIATOR");
      }
   }
}

