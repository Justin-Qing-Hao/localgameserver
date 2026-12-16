package modules.tenFight.view
{
   import com.ywxgame.models.manager.FightPowerManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.teamThree.model.TeamThreeProxy;
   import modules.teamThree.utils.TeamThreeConst;
   import modules.tenFight.model.TenFightProxy;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McPassword;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TenHallMediator extends EventMediator
   {
      
      private var viewer:TenHallView = new TenHallView();
      
      private var proxy:TenFightProxy;
      
      public function TenHallMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
         proxy = facade.retrieveProxy("TeamThreeProxy") as TenFightProxy;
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
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:Object = proxy.param;
         switch(param1)
         {
            case "btn_close":
               viewer.removeFromParent();
               break;
            case "btn_allList":
               facade.sendNotification("OPEN_TEAM_ALL_BATTLE");
               break;
            case "btn_autoAdd":
               proxy.autoAdd(_loc2_);
               break;
            case "btn_createRoom":
               proxy.createRoom(_loc2_);
               break;
            case "btn_refresh":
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
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW",TeamThreeConst.UPDATE_LIST];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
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

