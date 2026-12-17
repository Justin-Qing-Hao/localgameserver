package modules.tool
{
   import com.wdcgame.engine.model.SceneConfigVO;
   import com.ywxgame.models.manager.FunctionOpenManager;
   import com.ywxgame.models.manager.SocialManager;
   import com.ywxgame.models.manager.TaskManager;
   import flash.display.Sprite;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.constants.Const;
   import models.managers.CommandModelManager;
   import models.managers.DateModelManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.RequestVO;
   import models.vo.TownParam;
   import models.vo.module.ActivityVo;
   import models.vo.module.FunctionOpenVo;
   import models.vo.module.ItemVoManager;
   import modules.BasicMediator;
   import modules.tool.controller.ToolBottomCmd;
   import modules.tool.model.ToolManager;
   import modules.tool.model.ToolProxy;
   import modules.tool.view.ToolTopMediator;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ToolMainMediator extends BasicMediator
   {
      

      

      

      

      

      
      private var localSavePending:Boolean = false;
      
      private var localSaveTimeout:uint = 0;
      
      private var viewer:ToolMainModule;
      
      private var proxy:ToolProxy;
      
      private var fightPower:Number = 0;
      
      public function ToolMainMediator(param1:String = null, param2:Object = null)
      {
         ToolManager.initData();
         super(param1,param2);
         viewer = param2 as ToolMainModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      override protected function initStartupCommand() : void
      {
         if(GameData.stage)
         {

         }
         proxy = new ToolProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new ToolTopMediator("TOOL_TOP_MEDIATOR",viewComponent,moduleName));
         facade.registerCommand("TOOL_BOTTOM",ToolBottomCmd);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.dataType == "SHOW_HIDE_MAN")
         {
            if(param1.data == 1)
            {
               ModelManager.getIns().isTownCityShowOtherPlayer = false;
               facade.sendNotification("NF_TOWN_CITY_HIDE_OTHER_PLAYERS");
            }
            else
            {
               ModelManager.getIns().isTownCityShowOtherPlayer = true;
               facade.sendNotification("NF_TOWN_CITY_SHOW_OTHER_PLAYERS");
            }
         }
         else if(param1.dataType == "SAVE_LOCAL_GAME")
         {
            requestLocalSave();
         }
         else if(param1.dataType == "OPEN_BAG")
         {
            facade.sendNotification("CMD_CREATE_MODULE",param1.data,"backpack");
         }
         else if(param1.dataType == "INTO_CITY_WORLD")
         {
            if(GameData.isDevelopLocal)
            {
               goWorld();
            }
            else
            {
               CommandModelManager.goToWorld();
            }
         }
         else if(param1.dataType == "OPEN_CITY_OUT_SELECT")
         {
            if(SocialManager.getIns().showSocialBtn)
            {
               proxy.openCityOutSelect();
            }
         }
         else if(param1.dataType == "SHOW_HIDE_TOPTOOL")
         {
            facade.sendNotification("SHOW_HIDE_TOPTOOL",param1.data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CMD_CREATE_MODULE","CMD_CLOSE_MODULE",Const.NF_START_GAME,"cmdEnterScene","OPEN_TOOL_MAIN","CLOSE_TOOL_MAIN","UPDATE_TASK_NAVIGATE","UPDATE_DAY_RED","NF_ROLE_LEVEL_UPDATE","UPDATE_MAIL","UPDATE_LIGHT_EFFECT",Const.PUSH_CHAT_PRIVATE,Const.UPDATE_CHAT_PRIVATE,"UPDATE_SOCIAL","UPDATE_SOCIAL_SHOW","BTN_REFINE","BTN_REFINE_ALL","UPDATE_SERVER_TIME","UPDATE_UNION_JOIN_LEAVE","UPDATE_WANT_GO_WHERE","CLOSE_ROLE_HEAD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         switch(param1.getName())
         {
            case "cmdEnterScene":
               viewer.setData(param1.getBody());
               checkActivityButton();
               checkFunctionOpenButton();
               break;
            case Const.NF_START_GAME:
               viewer.setHeadData();
               break;
            case "CMD_CREATE_MODULE":
            case "CLOSE_ROLE_HEAD":
               viewer.showHide(false);
               break;
            case "CMD_CLOSE_MODULE":
               viewer.showHide(true);
               break;
            case "OPEN_TOOL_MAIN":
               viewer.visible = true;
               checkBtnEffect();
               break;
            case "CLOSE_TOOL_MAIN":
               viewer.visible = false;
               break;
            case "UPDATE_DAY_RED":
               viewer.iconShowHide("taskCanReceive",proxy.checkTask);
               TaskManager.getIns().type = 2;
               break;
            case "UPDATE_TASK_NAVIGATE":
               if(TaskManager.getIns().checkTaskIsComplete())
               {
                  viewer.addEffect("btn_rw");
               }
               else
               {
                  viewer.removeEffect("btn_rw");
               }
               checkFunctionOpenButton();
               break;
            case "NF_ROLE_LEVEL_UPDATE":
               viewer.updateLevel();
               checkFunctionOpenButton();
               checkBtnEffect();
               break;
            case "UPDATE_UNION_JOIN_LEAVE":
               checkFunctionOpenButton();
               break;
            case "UPDATE_MAIL":
               viewer.updateMail();
               break;
            case "UPDATE_SOCIAL":
               viewer.updateSocail();
               break;
            case "UPDATE_LIGHT_EFFECT":
               if(viewer.visible == true)
               {
                  checkBtnEffect();
               }
               break;
            case "BTN_REFINE":
               _loc2_ = param1.getBody();
               viewer.buttonShowHide(_loc2_.name,_loc2_.value);
               break;
            case "BTN_REFINE_ALL":
               viewer.buttonShowHideBtns(param1.getBody());
               break;
            case Const.PUSH_CHAT_PRIVATE:
            case Const.UPDATE_CHAT_PRIVATE:
               updateChatPrivate();
               break;
            case "UPDATE_SOCIAL_SHOW":
               viewer.setShowSocial();
               break;
            case "UPDATE_SERVER_TIME":
               this.checkIsOpenTime();
               break;
            case "UPDATE_WANT_GO_WHERE":
               viewer.updateChatPrivate(param1.getBody());
         }
      }
      
      private function updateChatPrivate() : void
      {
         viewer.showChatPrivate(true);
         if(facade.retrieveMediator("chatPrivate"))
         {
            viewer.showChatRedPoint(false);
         }
         else
         {
            viewer.showChatRedPoint(true);
         }
      }
      
      private function checkBtnEffect() : void
      {
         viewer.checkSafeLev();
         if(GameData.playerPos == "battle")
         {
            return;
         }
         facade.sendNotification("TOOL_BOTTOM",viewer);
         if(proxy.checkMaigcweapon)
         {
            viewer.addEffect("btn_fb");
         }
         else
         {
            viewer.removeEffect("btn_fb");
         }
         if(proxy.checkWing)
         {
            viewer.addEffect("btn_cb");
         }
         else
         {
            viewer.removeEffect("btn_cb");
         }
         if(proxy.checkFairy)
         {
            viewer.addEffect("fairy");
         }
         else
         {
            viewer.removeEffect("fairy");
         }
         if(proxy.checkFormation)
         {
            viewer.addEffect("formations");
         }
         else
         {
            viewer.removeEffect("formations");
         }
         if(proxy.checkHalo)
         {
            viewer.addEffect("halo");
         }
         else
         {
            viewer.removeEffect("halo");
         }
         if(proxy.checkSkill)
         {
            viewer.addEffect("btn_jn");
         }
         else if(proxy.checkChangeJob)
         {
            viewer.addEffect("btn_jn");
         }
         else
         {
            viewer.removeEffect("btn_jn");
         }
         if(proxy.checkEquip)
         {
            viewer.addEffect("btn_qh");
         }
         else
         {
            viewer.removeEffect("btn_qh");
         }
         if(proxy.checkTask)
         {
            viewer.iconShowHide("taskCanReceive",true);
         }
         else
         {
            viewer.iconShowHide("taskCanReceive",false);
         }
         if(proxy.checkVip)
         {
            viewer.addEffect("btn_vip","littleRed");
         }
         else
         {
            viewer.removeEffect("btn_vip");
         }
         if(proxy.checkHeartMedical)
         {
            viewer.addEffect("btn_xf");
         }
         else
         {
            viewer.removeEffect("btn_xf");
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_sc":
               proxy.openModule("mall");
               break;
            case "btn_bb":
               proxy.openModule("backpack");
               break;
            case "btn_jn":
               proxy.openModule("skill");
               break;
            case "btn_xf":
               proxy.openModule("heartMedical");
               break;
            case "btn_qh":
               proxy.openModule("refine");
               break;
            case "btn_fb":
               proxy.openModule("magicWeapon");
               break;
            case "btn_lc":
               proxy.openModule("petHorse");
               break;
            case "btn_rw":
               proxy.openModule("task");
               break;
            case "btn_cb":
               proxy.openModule("wing");
               break;
            case "btn_sz":
               proxy.openModule("systemSet");
               break;
            case "createTeam":
               proxy.openModule("createTeam");
               break;
            case "btn_sj":
               proxy.openModule("social");
               break;
            case "btn_yj":
               proxy.openModule("mail");
               break;
            case "btn_qz":
               Unify.openWebByUrl("http://my.4399.com/forums/mtag-83193 ");
               break;
            case "btn_vip":
               proxy.openModule("vip");
               break;
            case "fairy":
               proxy.openModule(param1);
               break;
            case "formations":
               proxy.openModule(param1);
               break;
            case "halo":
               proxy.openModule(param1);
               break;
            case "chatPrivate":
               proxy.openModule("chatPrivate");
         }
      }
      
      private function checkActivityButton() : void
      {
         var _loc5_:Boolean = false;
         var _loc2_:Object = null;
         var _loc7_:ActivityVo = null;
         var _loc1_:int = 0;
         var _loc3_:String = null;
         Unify.showTime(0);
         var _loc6_:Object = ItemVoManager.getIns().getConfigData("Activity");
         var _loc4_:Array = [];
         for(var _loc8_ in _loc6_)
         {
            _loc2_ = _loc6_[_loc8_];
            _loc7_ = new ActivityVo();
            _loc7_.location = _loc2_.location;
            _loc7_.weekDay = _loc2_.weekDay;
            _loc1_ = _loc7_.weekDay.indexOf(String(DateModelManager.getIns().week));
            _loc3_ = String(_loc2_.posName.split(";")[2]);
            if(GameData.isDevelopLocal || _loc1_ == -1 || _loc7_.location == "-1")
            {
               _loc4_.push({
                  "name":_loc3_,
                  "value":false
               });
            }
            else if(_loc7_.showLocation(2) || _loc7_.showLocation(3))
            {
               _loc7_.buildFromObject(_loc2_);
               _loc7_ = proxy.getChangeTime(_loc7_);
               _loc5_ = DateModelManager.getIns().isTimeWithin(_loc7_.showShelfTime,_loc7_.showUnderTime);
               _loc4_.push({
                  "name":_loc3_,
                  "value":_loc5_
               });
            }
         }
         facade.sendNotification("BTN_REFINE_ALL",_loc4_);
         Unify.showTime(1,"Activity查看按钮是否开启还是关闭");
      }
      
      private function checkFunctionOpenButton() : void
      {
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:FunctionOpenVo = null;
         var _loc1_:Boolean = false;
         Unify.showTime(0);
         var _loc2_:Array = [];
         if(UserModelManager.getIns().getCurretPlayerInfo())
         {
            _loc5_ = ItemVoManager.getIns().getConfigVosByKey("FunctionOpen");
            _loc4_ = 0;
            while(_loc4_ < _loc5_.length)
            {
               _loc3_ = _loc5_[_loc4_];
               _loc1_ = FunctionOpenManager.getIns().isOpenByVo(_loc3_);
               _loc2_.push({
                  "name":_loc3_.name,
                  "value":_loc1_
               });
               _loc4_++;
            }
         }
         facade.sendNotification("BTN_REFINE_ALL",_loc2_);
         Unify.showTime(1,"FunctionOpen查看按钮是否开启还是关闭");
         checkIsOpenTime();
      }
      
      private function checkIsOpenTime() : void
      {
         var _loc2_:* = null;
         var _loc8_:int = 0;
         var _loc1_:Boolean = false;
         var _loc7_:* = null;
         var _loc3_:Boolean = false;
      }
      
      private function goMainCity() : void
      {
         var _loc1_:int = 5;
         CommandModelManager.goToTown(_loc1_);
         facade.sendNotification("cmdEnterScene",{"sceneId":_loc1_});
      }
      
      private function goWorld() : void
      {
         if(GameData.isDevelopLocal)
         {
            var _localScene:SceneConfigVO = new SceneConfigVO();
            _localScene.id = 2;
            _localScene.type = 1;
            _localScene.assetName = "scene0";
            _localScene.dungeonId = -1;
            var _localTown:TownParam = new TownParam(2,-1,_localScene);
            if(GameData.stage)
            {
               GameData.stage.mouseChildren = true;
            }
            CommandModelManager.exitBattle();
            facade.sendNotification("cmdEnterScene",{"sceneId":2});
            UserModelManager.getIns().currentSceneId = 2;
            GameData.playerIsInTown = true;
            facade.sendNotification("nfGoToTown",_localTown);
            UserModelManager.getIns().enterTown(_localTown);
            return;
         }
         CommandModelManager.exitBattle();
         var _loc1_:TownParam = UserModelManager.getIns().getLastEnterTown();
         if(_loc1_)
         {
            CommandModelManager.goToTown(_loc1_.Id);
         }
         else
         {
            CommandModelManager.goToTown(1);
         }
      }
      
      private function requestLocalSave() : void
      {
         if(localSavePending)
         {
            return;
         }
         localSavePending = true;
         localSaveTimeout = setTimeout(onLocalSaveTimeout,10000);
         facade.sendNotification("cmdRequestServer",new RequestVO("scene.localAdminHandler.save",{},onLocalSaveResult,onLocalSaveAlways));
      }
      
      private function onLocalSaveResult(data:Object) : void
      {
         clearTimeout(localSaveTimeout);
         localSavePending = false;
         if(data && data.code == 200 && data.saved === true)
         {
            CreateComponent.createAutoWarnBar("游戏已保存");
         }
         else
         {
            CreateComponent.createAutoWarnBar("未能确认保存，请重试");
         }
      }
      
      private function onLocalSaveAlways(data:Object) : void
      {
         if(!data || data.code != 200)
         {
            clearTimeout(localSaveTimeout);
            localSavePending = false;
            CreateComponent.createAutoWarnBar("保存失败，请重试");
         }
      }
      
      private function onLocalSaveTimeout() : void
      {
         localSavePending = false;
         CreateComponent.createAutoWarnBar("未收到保存确认，请重试");
      }
      
      override public function onRemove() : void
      {
         clearTimeout(localSaveTimeout);
         if(GameData.stage)
         {

         }
         viewer.removeFromParent(true);
         viewer = null;
         super.onRemove();
      }
   }
}

