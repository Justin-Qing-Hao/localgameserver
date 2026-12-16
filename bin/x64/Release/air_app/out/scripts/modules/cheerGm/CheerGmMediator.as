package modules.cheerGm
{
   import modules.BasicMediator;
   import modules.cheerGm.model.CheerGmProxy;
   import modules.cheerGm.view.CGMRewardMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CheerGmMediator extends BasicMediator
   {
      
      private var viewer:CheerGmModule;
      
      private var proxy:CheerGmProxy;
      
      public function CheerGmMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as CheerGmModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.getGmCheerReward(param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new CheerGmProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new CGMRewardMediator("REWARD_MEDIATOR",viewComponent,moduleName));
         facade.sendNotification("OPEN_REWARD");
         proxy.getWorld({});
         viewer.visible = false;
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_WORLD");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_WORLD" === _loc2_)
         {
            viewer.visible = true;
            viewer.update();
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("CheerGmProxy");
         facade.removeMediator("REWARD_MEDIATOR");
      }
   }
}

