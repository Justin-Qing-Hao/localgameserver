package modules.petQualityUp
{
   import com.wdcgame.utils.SimpleTextLog;
   import models.vo.module.ItemVoManager;
   import modules.BasicMediator;
   import modules.petQualityUp.controller.SelectPetCmd;
   import modules.petQualityUp.model.PetQualityUpProxy;
   import modules.petQualityUp.view.PetListMediator;
   import modules.petQualityUp.view.PlayerRecommendMediator;
   import modules.petQualityUp.view.SystemRecommendMediator;
   import modules.petQualityUp.view.UpRecommendMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetQualityUpMediator extends BasicMediator
   {
      
      private var viewer:PetQualityUpModule;
      
      private var proxy:PetQualityUpProxy;
      
      public function PetQualityUpMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as PetQualityUpModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("SEND_PET_HOME");
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new PetQualityUpProxy();
         facade.registerProxy(proxy);
         facade.registerCommand("CMD_SELECT_PET",SelectPetCmd);
         facade.registerMediator(new SystemRecommendMediator("SYSTEM_RECOMMEND_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PlayerRecommendMediator("PLAYER_RECOMMEND_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new UpRecommendMediator("UP_RECOMMEND_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PetListMediator("PET_LIST_MEDIATOR",viewComponent,moduleName));
         SelectPetCmd.p1Pos = SelectPetCmd.p2Pos = "NO_PET";
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         if(param1.localData.type == "1")
         {
            viewer.getMainPanel().visible = false;
            facade.retrieveMediator("PET_LIST_MEDIATOR").getViewComponent().visible = false;
            facade.sendNotification("OPEN_UP_RECOMMEND");
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc3_:int = 0;
         super.buttonHandler(param1);
         var _loc2_:int = 376;
         var _loc4_:int = 374;
         if(param1 == "btn_player")
         {
            if(SelectPetCmd.p1Vo && SelectPetCmd.p2Vo)
            {
               viewer.alert(_loc4_,"位置已满");
               return;
            }
            if(SelectPetCmd.checkPos("FROM_MYSELF"))
            {
               SelectPetCmd.playerRecommendId = viewer.recommendPlayerId;
               SelectPetCmd.myPetInfoVo = viewer.recommendPlayerPetInfoVo;
               proxy.getRecommend({"key":SelectPetCmd.playerRecommendId});
            }
            else
            {
               viewer.alert(_loc2_,"请放上自己的一只灵宠");
            }
         }
         else if(param1 == "btn_system")
         {
            if(SelectPetCmd.p1Vo && SelectPetCmd.p2Vo)
            {
               viewer.alert(_loc4_,"位置已满");
               return;
            }
            if(SelectPetCmd.checkPos("FROM_MYSELF"))
            {
               _loc3_ = viewer.petId;
               if(ItemVoManager.getIns().hasConfigVoById(_loc3_,"PetLabel"))
               {
                  facade.sendNotification("OPEN_SYSTEM_CONTROL",viewer.recommendSystemId);
               }
               else
               {
                  viewer.alert(377,"系统中找不到配置" + _loc3_);
                  SimpleTextLog.getIns().log("系统中找不到配置" + _loc3_);
               }
            }
            else
            {
               viewer.alert(_loc2_,"请放上自己的一只灵宠");
            }
         }
         else if(param1 == "btn_submit")
         {
            if(viewer.hasTwoPet)
            {
               if(viewer.itemIsEnough)
               {
                  if(SelectPetCmd.checkPos("FROM_SYSTEM"))
                  {
                     proxy.andSystem(viewer.andSystemData);
                  }
                  else if(SelectPetCmd.checkPos("FROM_PLAYER"))
                  {
                     proxy.andPlayer(viewer.andPlayerData);
                  }
                  else if(SelectPetCmd.checkPos("FROM_MYSELF"))
                  {
                     proxy.andMyself(viewer.andMySelfData);
                  }
               }
            }
            else
            {
               viewer.alert(0,"灵宠数量不够");
            }
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("SEND_PET_FACTORY");
         nameList.push("UPDATE_PET");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "SEND_PET_FACTORY":
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_PET":
               viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("PetQualityUpProxy");
         facade.removeMediator("SYSTEM_RECOMMEND_MEDIATOR");
         facade.removeMediator("PLAYER_RECOMMEND_MEDIATOR");
         facade.removeMediator("UP_RECOMMEND_MEDIATOR");
         facade.removeMediator("PET_LIST_MEDIATOR");
         facade.removeCommand("CMD_SELECT_PET");
         SelectPetCmd.removeData1();
         SelectPetCmd.removeData2();
      }
   }
}

