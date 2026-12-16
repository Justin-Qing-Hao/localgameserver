package modules.greetCard
{
   import models.vo.module.GreetCardLevelVo;
   import modules.BasicMediator;
   import modules.greetCard.model.GreetCardProxy;
   import modules.greetCard.view.GreetCardUpdateMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GreetCardMediator extends BasicMediator
   {
      
      private var viewer:GreetCardModule;
      
      private var proxy:GreetCardProxy;
      
      public function GreetCardMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as GreetCardModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new GreetCardProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new GreetCardUpdateMediator("DT_ITEM_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc3_:GreetCardLevelVo = null;
         super.buttonHandler(param1);
         var _loc2_:Object = viewer.param;
         switch(param1)
         {
            case "btn_update":
               _loc3_ = Unify.vo(_loc2_.itemId,"GreetCardLevel");
               if(_loc3_ && _loc3_.nextId > 0)
               {
                  facade.sendNotification("OPEN_ITEM",_loc2_);
               }
               else
               {
                  proxy.alert(0,"已达到最高等级");
               }
               break;
            case "btn_getReward":
               proxy.getReward(_loc2_);
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_ITEM");
         nameList.push("UPDATE_LEVEL");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_ITEM":
               viewer.update();
               break;
            case "UPDATE_LEVEL":
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("GreetCardProxy");
         facade.removeMediator("DT_ITEM_MEDIATOR");
      }
   }
}

