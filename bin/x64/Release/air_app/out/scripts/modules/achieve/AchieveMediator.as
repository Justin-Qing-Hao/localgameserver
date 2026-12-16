package modules.achieve
{
   import modules.BasicMediator;
   import modules.achieve.model.AchieveProxy;
   import modules.achieve.view.AchieveGetRewardMediator;
   import modules.achieve.view.AchieveRankMediator;
   import modules.achieve.view.AchieveRewardMediator;
   import modules.achieve.view.AchieveShowGetMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AchieveMediator extends BasicMediator
   {
      
      private var viewer:AchieveModule;
      
      public function AchieveMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as AchieveModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1.data == 0)
         {
            facade.sendNotification("OPEN_ACHIEVE");
         }
         else if(param1.data == 1)
         {
            facade.sendNotification("OPEN_REWARD");
         }
         else if(param1.data == 2)
         {
            facade.sendNotification("OPEN_RANK");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new AchieveProxy());
         facade.registerMediator(new AchieveRankMediator("MED_ACHIEVE",viewComponent,moduleName));
         facade.registerMediator(new AchieveShowGetMediator("MED_RANK",viewComponent,moduleName));
         facade.registerMediator(new AchieveRewardMediator("MED_REWARD",viewComponent,moduleName));
         facade.registerMediator(new AchieveGetRewardMediator("GET_REWARD_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_RED_POINT");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_RED_POINT" === _loc2_)
         {
            if(viewer.parent)
            {
               viewer.updateRed();
            }
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("AchieveProxy");
         facade.removeMediator("MED_ACHIEVE");
         facade.removeMediator("MED_RANK");
         facade.removeMediator("MED_REWARD");
         facade.removeMediator("GET_REWARD_MEDIATOR");
      }
   }
}

