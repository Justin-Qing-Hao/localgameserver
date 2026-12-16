package modules.growthChallenge
{
   import modules.BasicMediator;
   import modules.growthChallenge.model.GrowthChallengeProxy;
   import modules.growthChallenge.view.GCBuffMediator;
   import modules.growthChallenge.view.GCLoginMediator;
   import modules.growthChallenge.view.GCNewFashionMediator;
   import modules.growthChallenge.view.GCNewPlayerMediator;
   import modules.growthChallenge.view.GCTaskMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GrowthChallengeMediator extends BasicMediator
   {
      
      private var viewer:GrowthChallengeModule;
      
      public function GrowthChallengeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as GrowthChallengeModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("close_gc_view");
         switch(param1.data)
         {
            case 0:
               facade.sendNotification("OPEN_GC_LOGIN",viewer.content);
               break;
            case 1:
               facade.sendNotification("OPEN_GC_BUFF",viewer.content);
               break;
            case 2:
               facade.sendNotification("OPEN_NEW_PLAYER",viewer.content);
               break;
            case 3:
               facade.sendNotification("OPEN_TASK",viewer.content);
               break;
            case 4:
               facade.sendNotification("OPEN_NEW_FASHION",viewer.content);
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new GrowthChallengeProxy());
         facade.registerMediator(new GCBuffMediator("GC_BUFF",viewComponent,moduleName));
         facade.registerMediator(new GCLoginMediator("GC_LOGIN",viewComponent,moduleName));
         facade.registerMediator(new GCNewPlayerMediator("GC_NEW_PLAYER",viewComponent,moduleName));
         facade.registerMediator(new GCTaskMediator("GC_TASK",viewComponent,moduleName));
         facade.registerMediator(new GCNewFashionMediator("GC_NEW_FASHION",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_LIGHT_EFFECT","UPDATE_ITEM");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_LIGHT_EFFECT":
            case "UPDATE_ITEM":
               break;
            default:
               return;
         }
         viewer.updateRedPoint();
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("GrowthChallengeProxy");
         facade.removeMediator("GC_BUFF");
         facade.removeMediator("GC_LOGIN");
         facade.removeMediator("GC_NEW_PLAYER");
         facade.removeMediator("GC_TASK");
         facade.removeMediator("GC_NEW_FASHION");
      }
   }
}

