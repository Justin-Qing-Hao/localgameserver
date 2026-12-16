package modules.systemSet.view
{
   import com.ywxgame.models.manager.SeverStoreManager;
   import flash.display.Sprite;
   import models.GameData;
   import models.constants.Const;
   import models.vo.GameDataSystemData;
   import models.vo.RequestVO;
   import modules.EventMediator;
   import modules.systemSet.model.SystemVo;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MoreSetMediator extends EventMediator
   {
      
      private var viewer:MoreSetView = new MoreSetView();
      
      public function MoreSetMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(param1 == "btn_ejmm")
         {
            facade.sendNotification("CLOSE_MODULE");
            facade.sendNotification("CMD_CREATE_MODULE",{"type":"home"},"secondPassword");
         }
      }
      
      override protected function renderComplete() : void
      {
         super.renderComplete();
         viewer.getMainPanel().mc.btn_close.addEventListener("click",onBtnClick);
         viewer.getMainPanel().mc.btn_ejmm.addEventListener("click",onBtnClick);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var p:int;
         var vo:RequestVO;
         var e:MoonEvent = param1;
         var systemVo:SystemVo = GameDataSystemData.systemData.readSo();
         var data:Object = e.data;
         switch(e.dataType)
         {
            case "SET_PAUSE":
               systemVo.setGamePause(int(data));
               break;
            case "SET_QUALITY":
               systemVo.setGameQuality(int(data) + 1);
               facade.sendNotification(Const.CMD_GAME_QUALITY_CHANGE,systemVo.gameQuality);
               break;
            case "SET_FIREWORKS":
               systemVo.setGameFireworks(int(data));
               break;
            case "SET_SHOW_NEW":
               systemVo.sethideNew(int(data));
               break;
            case "SET_AUTO_PICK":
               systemVo.setAutoPick(int(data));
               break;
            case "SET_SHOW_EMOJI":
               systemVo.sethideEmoji(int(data));
               break;
            case "SET_JOIN_BATTLE":
               if(GameData.playerIsInTown)
               {
                  p = 0;
                  if(data.value)
                  {
                     p = int(data.pNum);
                  }
                  vo = new RequestVO("scene.userHandler.saveClientStore",{
                     "key":SeverStoreManager.getIns().getJointKey(),
                     "value":{"pNum":p}
                  },function(param1:Object):void
                  {
                     if(param1.code == 200)
                     {
                        SeverStoreManager.getIns().SetNotJoinValue(p);
                     }
                  });
                  facade.sendNotification("cmdRequestServer",vo);
                  if(data.value)
                  {
                     if(data.pNum == 1)
                     {
                        facade.sendNotification("CMD_JOIN_BATTLE_PLAYER",{
                           "num":2,
                           "noJoin":!data.value
                        });
                     }
                     else if(data.pNum == 2)
                     {
                        facade.sendNotification("CMD_JOIN_BATTLE_PLAYER",{
                           "num":1,
                           "noJoin":!data.value
                        });
                     }
                  }
               }
               facade.sendNotification("CMD_JOIN_BATTLE_PLAYER",{
                  "num":data.pNum,
                  "noJoin":data.value
               });
               return;
            case "SET_TEAM_SELECT":
               p = 0;
               if(data.value)
               {
                  p = int(data.pNum);
               }
               vo = new RequestVO("scene.userHandler.saveClientStore",{
                  "key":SeverStoreManager.getIns().getTeamSelectKey(),
                  "value":{"pNum":p}
               },function(param1:Object):void
               {
                  if(param1.code == 200)
                  {
                     SeverStoreManager.getIns().SetTeamSelectValue(p);
                  }
               });
               facade.sendNotification("cmdRequestServer",vo);
               return;
         }
         GameDataSystemData.systemData.writeSo(systemVo);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MORE_SET"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_MORE_SET" === _loc2_)
         {
            container.addChild(viewer);
         }
      }
      
      override public function onRemove() : void
      {
         if(viewer)
         {
            if(viewer.parent)
            {
               viewer.getMainPanel().mc.btn_close.removeEventListener("click",onBtnClick);
               viewer.getMainPanel().mc.btn_ejmm.removeEventListener("click",onBtnClick);
            }
            viewer.dispose();
            viewer = null;
         }
         container = null;
      }
   }
}

