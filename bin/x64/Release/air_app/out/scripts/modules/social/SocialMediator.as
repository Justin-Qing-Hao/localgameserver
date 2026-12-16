package modules.social
{
   import com.ywxgame.models.manager.UnionManager;
   import modules.BasicMediator;
   import modules.social.model.SocialProxy;
   import modules.social.view.SocialListMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SocialMediator extends BasicMediator
   {
      
      private var viewer:SocialModule;
      
      private var proxy:SocialProxy;
      
      public function SocialMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as SocialModule;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.type == "event-click")
         {
            switch(param1.data)
            {
               case 0:
                  proxy.getFriends({});
                  break;
               case 1:
                  proxy.getUnions({"leagueId":UnionManager.getIns().myUnionId});
            }
         }
         if(param1.type == "change")
         {
            proxy.setOnLine(int(param1.data));
         }
         facade.sendNotification("SOCIAL_UPDATE_TAB",param1.data);
      }
      
      override public function setInitData(param1:Object) : void
      {
         trace(param1);
         facade.sendNotification("UPDATE_TYPE",param1.localData);
         viewer.updateType(param1.localData);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_SOCIAL");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("UPDATE_SOCIAL" === _loc2_)
         {
            viewer.updateSocail();
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new SocialProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new SocialListMediator("SOCIAL_LIST_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btnAddFriend")
         {
            facade.sendNotification("CMD_CREATE_MODULE",null,"addFriend");
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("SOCIAL_LIST_MEDIATOR");
         facade.removeProxy("SocialProxy");
      }
   }
}

