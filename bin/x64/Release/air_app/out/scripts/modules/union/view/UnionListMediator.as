package modules.union.view
{
   import flash.display.Sprite;
   import modules.union.view.utils.UnionApplyCaptchaView;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionListMediator extends UnionBasicMediator
   {
      
      private var viewer:UnionListView = new UnionListView();
      
      private var applyCaptchaView:UnionApplyCaptchaView;
      
      public function UnionListMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("change",onSendMessage);
         viewer.newAddEventListener("SHOW_ONE_LIST",onSendMessage);
         viewer.newAddEventListener("CHANGE_LIST",onSendMessage);
         applyCaptchaView = new UnionApplyCaptchaView(param3);
         applyCaptchaView.newAddEventListener("change",onSendMessage2);
      }
      
      private function onSendMessage2(param1:MoonEvent) : void
      {
         proxy.applyToJoin(param1.data);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(param1.type == "CHANGE_LIST")
         {
            if(_loc2_ == 0)
            {
               proxy.listVitality(null);
            }
            else if(_loc2_ == 1)
            {
               proxy.listRecommend(null);
            }
            else if(_loc2_ == 2)
            {
               proxy.list({"page":1});
            }
         }
         else if(param1.type == "change")
         {
            proxy.list({"page":_loc2_});
         }
         else if(param1.type == "event-click")
         {
            if(_loc2_.password != 0)
            {
               container.addChild(applyCaptchaView);
               applyCaptchaView.setParam(_loc2_);
               return;
            }
            if(_loc2_.type == 0)
            {
               proxy.applyToJoin(_loc2_);
            }
         }
         else if(param1.type == "SHOW_ONE_LIST")
         {
            proxy.seekUnion({"name":param1.data});
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_UNION");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_UNION_LIST_MEDIATOR","GET_UNION_INFO","league.leagueHandler.searchLeague"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_UNION_LIST_MEDIATOR":
               container.addChild(viewer);
               break;
            case "GET_UNION_INFO":
               if(viewer.parent)
               {
                  viewer.setData();
               }
               break;
            case "league.leagueHandler.searchLeague":
               viewer.showSeek(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         viewer.newRemoveEventListener("event-click",onSendMessage);
         viewer.newRemoveEventListener("change",onSendMessage);
         viewer.newRemoveEventListener("SHOW_ONE_LIST",onSendMessage);
         viewer.newRemoveEventListener("CHANGE_LIST",onSendMessage);
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

