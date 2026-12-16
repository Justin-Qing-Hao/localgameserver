package modules.gameEnter.view
{
   import com.ywxgame.models.manager.RecordUserManager;
   import com.ywxgame.models.vo.RecordUserVo;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.external.ExternalInterface;
   import flash.text.TextField;
   import models.GameData;
   import modules.EventMediator;
   import modules.gameEnter.model.GEProxy;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RecordMediator extends EventMediator
   {
      
      private var viewer:RecordView = new RecordView();
      
      private var saveNum:int = 0;
      
      private var proxy:GEProxy;
      
      public function RecordMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("GEProxy") as GEProxy;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         saveNum = int(param1.data);
         if(param1.dataType == "RECORD_ENTER")
         {
            enterRecord(saveNum);
            viewer.removeFromParent();
         }
         else
         {
            createRemoveWarnBar();
         }
      }
      
      private function createRemoveWarnBar() : void
      {
         if(RecordUserManager.getIns().getRecordCount() == 1)
         {
            proxy.alert(0,"最后一个存档不能删除");
            return;
         }
         var _loc1_:WarnBar = CreateComponent.createWarnBar("如果你确定要删除");
         _loc1_.label = TipsManager.common("如果你确定要删除此档，请在输入框") + "<br>" + TipsManager.common("内输入") + TipsManager.red("“确认删除”") + TipsManager.common("四个字");
         _loc1_.newAddEventListener("sure",onWarnHandler);
         _loc1_.setSize(470,260);
         _loc1_.setInput(370,280,200,35);
         _loc1_.sureContent = "确认删除";
         var _loc2_:TextField = TextManager.createTextField(255,385,410,23,"center",16,0);
         _loc2_.text = Unify.tip(588,[RecordUserManager.getIns().recordCount,16]);
         _loc1_.addChild(_loc2_);
      }
      
      private function onWarnHandler(param1:MoonEvent) : void
      {
         var _loc2_:WarnBar = param1.currentTarget as WarnBar;
         _loc2_.newRemoveEventListener("sure",onWarnHandler);
         _loc2_ = null;
         proxy.sendMessage("connector.roleHandler.deleteRecord",deleteIsSucceed,{"index":saveNum});
      }
      
      private function deleteIsSucceed(param1:Object) : void
      {
         if(param1.code == 200)
         {
            RecordUserManager.getIns().updateRecordCount(param1.recordCount);
            RecordUserManager.getIns().removeRecordByIndex(saveNum);
            viewer.setRecordPanel();
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:String = param1;
         if("btn_close" === _loc2_)
         {
            viewer.removeFromParent();
            if(GameData.onlyShowRecord)
            {
               GameData.stage.dispatchEvent(new Event("clear"));
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_RECORD_MEDIATOR","RECORD_CLOSE","UPDATE_RECORD_MEDIATOR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_RECORD_MEDIATOR":
               container.addChild(viewer);
               viewer.setRecordPanel();
               if(viewer.recordCount == 0)
               {
                  facade.sendNotification("SELECTP1P2_MEDIATOR",saveNum);
               }
               if(GameData.isDebug)
               {
                  enterRecord(1);
               }
               break;
            case "RECORD_CLOSE":
               viewer.removeFromParent();
               break;
            case "UPDATE_RECORD_MEDIATOR":
               viewer.setRecordPanel();
         }
      }
      
      private function enterRecord(param1:int) : void
      {
         var _loc2_:RecordUserVo = RecordUserManager.getIns().data[param1];
         if(_loc2_.status != 3)
         {
            if(_loc2_.status == 0)
            {
               facade.sendNotification("SELECTP1P2_MEDIATOR",param1);
            }
            else
            {
               CreateComponent.createAutoWarnBar("正在读取存档",-1,29,true);
               try
               {
                  facade.sendNotification("cmdEnterRecord",_loc2_);
               }
               catch(entryError:Error)
               {
                  CreateComponent.closeAutoWarnBar();
                  GameData.playerIsInGameMenu = true;
                  if(ExternalInterface.available)
                  {
                     ExternalInterface.call("zm5ShowRecordError","启动读档失败 " + entryError.toString());
                  }
                  else
                  {
                     CreateComponent.createAutoWarnBar("启动读档失败 " + entryError.toString());
                  }
                  return;
               }
            }
         }
         GameData.playerIsInGameMenu = false;
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

