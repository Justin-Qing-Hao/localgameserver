package modules.monsterCard
{
   import modules.BasicMediator;
   import modules.monsterCard.model.MCProxy;
   import modules.monsterCard.view.MCBagMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MonsterCardMediator extends BasicMediator
   {
      
      private var viewer:MonsterCardModule;
      
      private var proxy:MCProxy;
      
      public function MonsterCardMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as MonsterCardModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new MCProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new MCBagMediator("MID_RULE_MEDIATOR",viewComponent,moduleName));
         facade.sendNotification("OPEN_MID_RULE");
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btn_ajsz")
         {
            proxy.openModule("keyboardSet",1);
         }
         else if(param1 == "btn_activity" || param1 == "btn_upgrade")
         {
            proxy.upgrade({"id":viewer.mcardLevelId});
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         this.nameList.push("SELECT","UPDATE");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "SELECT":
               viewer.setData(param1.getBody());
               break;
            case "UPDATE":
               viewer.update();
               viewer.playSkill();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("MonsterCardProxy");
         facade.removeMediator("MID_RULE_MEDIATOR");
      }
   }
}

