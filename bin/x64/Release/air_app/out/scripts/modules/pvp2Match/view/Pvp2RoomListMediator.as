package modules.pvp2Match.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.pvp2Match.model.Pvp2MatchProxy;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McPassword;
   import org.puremvc.as3.interfaces.INotification;
   
   public class Pvp2RoomListMediator extends EventMediator
   {
      
      private var viewer:Pvp2RoomListView = new Pvp2RoomListView();
      
      private var proxy:Pvp2MatchProxy;
      
      public function Pvp2RoomListMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("Pvp2MathProxy") as Pvp2MatchProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(param1 == "btnFind")
         {
            this.createFind();
         }
         else if(param1 == "btnChange")
         {
            proxy.roomList({});
         }
      }
      
      protected function createFind() : void
      {
         var callBack:* = function(param1:Object):void
         {
            proxy.enterRoom({
               "roomId":param1,
               "seek":1
            });
         };
         var mcPassword:McPassword = new McPassword("请输入房间号");
         mcPassword.addBtnCancel();
         mcPassword.setTxtInput("",15);
         mcPassword.backFunction = callBack;
         viewer.addChild(mcPassword);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(_loc2_.lock == 1)
         {
            _loc2_["type"] = 3;
            facade.sendNotification("CMD_PASSWORD_VIEW",_loc2_);
         }
         else
         {
            proxy.enterRoom(_loc2_);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PVP_ROOM_LIST","UPDATE_ROOM_LIST","onPlayerJoinWaitingRoom"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_PVP_ROOM_LIST":
               viewer.visible = false;
               container.addChild(viewer);
               proxy.roomList({});
               break;
            case "UPDATE_ROOM_LIST":
               viewer.visible = true;
               viewer.update(param1.getBody());
               break;
            case "onPlayerJoinWaitingRoom":
               viewer.removeFromParent();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
      }
   }
}

