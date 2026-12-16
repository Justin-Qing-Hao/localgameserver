package modules.chat
{
   import com.ywxgame.models.manager.SocialManager;
   import com.ywxgame.models.manager.UnionManager;
   import models.constants.Const;
   import modules.BasicMediator;
   import modules.chat.controller.ChatMessageCmd;
   import modules.chat.model.ChatProxy;
   import modules.chat.view.InputMediator;
   import modules.chat.view.OutputMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ChatMediator extends BasicMediator
   {
      
      private var viewer:ChatModule;
      
      private var isShow:Boolean = true;
      
      private var proxy:ChatProxy;
      
      public function ChatMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as ChatModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(proxy)
         {
            if(param1.dataType == "only")
            {
               proxy.setInputType(int(param1.data));
            }
            else if(param1.dataType == "showChat")
            {
               facade.sendNotification("SHOW_MESSAGE_TOTAL");
            }
            else
            {
               proxy.setType(int(param1.data));
               facade.sendNotification("SHOW_MESSAGE_TOTAL");
            }
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new ChatProxy();
         facade.registerProxy(proxy);
         facade.registerCommand("CMD_CHAT_MESSAGE",ChatMessageCmd);
         facade.registerMediator(new OutputMediator("OUTPUT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new InputMediator("INPUT_MEDIATOR",viewComponent,moduleName));
      }
      
      private function checkOpen() : void
      {
         if(UnionManager.getIns().myUnionId == "")
         {
            viewer.setVisible(false);
         }
         else
         {
            viewer.setVisible(true);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_UNION_JOIN_LEAVE","SHOW_MESSAGE_ONE","UPDATE_SOCIAL_SHOW",Const.NF_START_GAME,"CHAT_OPEN_CLOSE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_UNION_JOIN_LEAVE":
               checkOpen();
               break;
            case "SHOW_MESSAGE_ONE":
               viewer.checkIsShowRedIcon();
               break;
            case Const.NF_START_GAME:
            case "UPDATE_SOCIAL_SHOW":
               viewer.y = SocialManager.getIns().showChat ? 0 : 1000;
               break;
            case "CHAT_OPEN_CLOSE":
               if(SocialManager.getIns().showChat == false)
               {
                  viewer.y = int(param1.getBody());
               }
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("OUTPUT_MEDIATOR");
         facade.removeMediator("INPUT_MEDIATOR");
      }
   }
}

