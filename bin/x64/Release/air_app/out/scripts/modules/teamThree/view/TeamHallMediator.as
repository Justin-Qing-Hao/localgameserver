package modules.teamThree.view
{
   import com.ywxgame.models.manager.FightPowerManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.teamThree.model.TeamThreeProxy;
   import modules.teamThree.utils.TeamThreeConst;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McPassword;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TeamHallMediator extends EventMediator
   {
      
      private var viewer:TeamHallView = new TeamHallView();
      
      private var proxy:TeamThreeProxy;
      
      public function TeamHallMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("change",onSendMessage2);
         proxy = facade.retrieveProxy("TeamThreeProxy") as TeamThreeProxy;
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc5_:Object = param1.data;
         var _loc6_:String = _loc5_.type;
         var _loc2_:Number = FightPowerManager.getIns().currentFight;
         var _loc4_:Number = Number(_loc5_.fightPower);
         var _loc3_:Object = TeamThreeProxy.setParam(_loc5_);
         _loc3_["dungeonId"] = viewer.dungeonId;
         var _loc7_:String = _loc6_;
         if("BTN_ADD" === _loc7_)
         {
            if(_loc2_ < _loc4_)
            {
               proxy.alert(0,"战力不足");
               return;
            }
            if(_loc5_.lock)
            {
               facade.sendNotification("CMD_PASSWORD_VIEW",_loc3_);
               return;
            }
            proxy.enterRoom(_loc3_);
         }
      }
      
      private function onSendMessage2(param1:MoonEvent) : void
      {
         requestData(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:Object = {"dungeonId":viewer.dungeonId};
         _loc2_ = TeamThreeProxy.setParam(_loc2_);
         switch(param1)
         {
            case "btn_close":
               viewer.removeFromParent();
               break;
            case "btn_autoAdd":
               proxy.autoAdd(_loc2_);
               viewer.addCover(1);
               break;
            case "btn_createRoom":
               proxy.createRoom(_loc2_);
               break;
            case "btn_refresh":
               proxy.alert(0,"刷新成功");
               proxy.refreshHall(_loc2_);
               break;
            case "btnFind":
               this.createFind();
         }
      }
      
      protected function createFind() : void
      {
         var callBack:* = function(param1:Object):void
         {
            proxy.seekRoom({"roomId":param1});
         };
         var mcPassword:McPassword = new McPassword("请输入房间号");
         mcPassword.addBtnCancel();
         mcPassword.setTxtInput("",15);
         mcPassword.backFunction = callBack;
         viewer.addChild(mcPassword);
      }
      
      private function requestData(param1:Object) : void
      {
         viewer.dungeonId = Number(param1);
         var _loc2_:Object = {"dungeonId":param1};
         _loc2_ = TeamThreeProxy.setParam(_loc2_);
         proxy.refreshHall(_loc2_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_TEAM_HALL",TeamThreeConst.UPDATE_LIST];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_TEAM_HALL":
               this.requestData(param1.getBody());
               break;
            case TeamThreeConst.UPDATE_LIST:
               if(viewer.parent == null)
               {
                  container.addChild(viewer);
               }
               viewer.setData(param1.getBody());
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

