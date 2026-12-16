package modules.relicTreasure
{
   import models.vo.module.RelicTreasureVo;
   import modules.BasicMediator;
   import modules.relicTreasure.model.RelicTreasureProxy;
   import modules.relicTreasure.view.RTFightMediator;
   import modules.relicTreasure.view.RTGuessMediator;
   import modules.relicTreasure.view.RTPropMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RelicTreasureMediator extends BasicMediator
   {
      
      private var viewer:RelicTreasureModule;
      
      private var proxy:RelicTreasureProxy;
      
      public function RelicTreasureMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as RelicTreasureModule;
         viewer.newAddEventListener("event-click",onClick);
         viewer.newAddEventListener("complete",onTask);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:RelicTreasureVo = param1.data as RelicTreasureVo;
         switch(_loc2_.eventId)
         {
            case "1":
            case "2":
            case "3":
            case "4":
               facade.sendNotification("OPEN_RT_FIGHT",_loc2_);
               break;
            default:
               facade.sendNotification("OPEN_RT_PROP",_loc2_);
         }
      }
      
      private function onTask(param1:MoonEvent) : void
      {
         proxy.commit({"qId":param1.data.id});
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new RelicTreasureProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new RTPropMediator("RT_PROP_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new RTFightMediator("RT_FIGHT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new RTGuessMediator("RT_GUESS_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_VIEW");
         nameList.push("UPDATE_TASK_NAVIGATE");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_VIEW":
               viewer.updateView();
               break;
            case "UPDATE_TASK_NAVIGATE":
               viewer.updateView();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("RelicTreasureProxy");
         facade.removeMediator("RT_PROP_MEDIATOR");
         facade.removeMediator("RT_FIGHT_MEDIATOR");
         facade.removeMediator("RT_GUESS_MEDIATOR");
      }
   }
}

