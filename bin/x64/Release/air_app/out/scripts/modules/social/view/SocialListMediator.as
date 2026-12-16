package modules.social.view
{
   import flash.display.Sprite;
   import models.vo.module.ItemVoManager;
   import modules.EventMediator;
   import modules.social.model.SocialProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SocialListMediator extends EventMediator
   {
      
      private var viewer:SocialListView = new SocialListView();
      
      private var proxy:SocialProxy;
      
      public function SocialListMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         container.addChild(viewer);
         proxy = facade.retrieveProxy("SocialProxy") as SocialProxy;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         var data:Object = e.data;
         switch(int(e.dataType) - 9)
         {
            case 0:
               proxy.goPk(data);
               break;
            case 1:
               facade.sendNotification("CMD_CREATE_CHAT_PRIVATE",data);
               break;
            case 2:
               proxy.checkPerson({"uid":data.uid});
               break;
            case 9:
               viewer.againSure(0,ItemVoManager.getIns().getTipIdAndReplace(291,"name",data.name)).backFunction = (function():*
               {
                  var back:Function;
                  return back = function():void
                  {
                     viewer.updateBeforeDeleteNum();
                     proxy.removeFriend({"targetId":data.uid});
                  };
               })();
               break;
            case 15:
               facade.sendNotification("CMD_SOCIAL_RENAME",data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["SOCIAL_LIST_REFRESH","SOCIAL_UPDATE_TAB","UPDATE_TYPE","UPDATE_SOCIAL_RENAME"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "SOCIAL_LIST_REFRESH":
               viewer.setData(param1.getBody());
               break;
            case "SOCIAL_UPDATE_TAB":
               viewer.tabbarIndex = int(param1.getBody());
               break;
            case "UPDATE_TYPE":
               viewer.setType(param1.getBody());
               proxy.isOnline = viewer.onlyShowOnline;
               break;
            case "UPDATE_SOCIAL_RENAME":
               proxy.updateName(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

