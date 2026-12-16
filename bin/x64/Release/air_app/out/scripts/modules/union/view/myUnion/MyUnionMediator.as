package modules.union.view.myUnion
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.Sprite;
   import modules.union.view.UnionBasicMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MyUnionMediator extends UnionBasicMediator
   {
      
      private var viewer:MyUnionView = new MyUnionView();
      
      private var bagType:int;
      
      public function MyUnionMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function requestData() : void
      {
         proxy.getUnionInfo({"leagueId":UnionManager.getIns().myUnionId});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_UNION");
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:int = int(param1.data);
         facade.sendNotification("CLOSE_VIEW");
         switch(_loc2_)
         {
            case 0:
               facade.sendNotification("OPEN_UNION_INFO_MEDIATOR");
               break;
            case 1:
               facade.sendNotification("OPEN_UNION_MEMBER_MEDIATOR");
               break;
            case 2:
               facade.sendNotification("OPEN_UNION_LOG_MEDIATOR");
               break;
            case 3:
               facade.sendNotification("OPEN_UNION_APPLY_MEDIATOR");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MY_UNION_MEDIATOR","GET_UNION_INFO"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_MY_UNION_MEDIATOR":
               container.addChild(viewer);
               requestData();
               break;
            case "GET_UNION_INFO":
               if(viewer.parent)
               {
                  viewer.setData();
               }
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

