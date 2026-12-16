package controllers
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.display.DisplayObject;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import localfix.LocalActivityUI;
   import localfix.LocalDailyFourUI;
   import localfix.LocalDemonTowerUI;
   import localfix.LocalPetTrialUI;
   import localfix.StageDetails;
   import localfix.StageTrace;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import models.managers.TowerModelManager;
   import models.managers.UserModelManager;
   import models.vo.BattleLevelParam;
   import models.vo.RequestVO;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CreateBattleServerCmd extends SimpleCommand
   {
      
      private var _levelParam:BattleLevelParam;
      
      public function CreateBattleServerCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var rout:String;
         var param:Object;
         var req:RequestVO;
         var notification:INotification;
         try
         {
            new URLLoader().load(new URLRequest("http://127.0.0.1:8000/__zm5aw/SERVER_EXEC"));
         }
         catch(ignored:*)
         {
         }
         StageTrace.phase("server.execute");
         if(LocalDailyFourUI.create(param1.getBody()))
         {
            return;
         }
         if(LocalDemonTowerUI.create(param1.getBody()))
         {
            return;
         }
         if(LocalPetTrialUI.create(param1.getBody()))
         {
            return;
         }
         StageDetails.beginRequest();
         notification = param1;
         "cmdCreateBattleServer";
         _levelParam = notification.getBody() as BattleLevelParam;
         if(!_levelParam)
         {
            throw new Error("CreateBattleCmd.body参数不对");
         }
         SimpleTextLog.getIns().log("CreateBattleServerCmd_levelParam.Config.id=" + _levelParam.Config.id);
         if(false && !_levelParam.isMultiplayer)
         {
            _levelParam.ServerRand = _levelParam.MyRand;
            BattleModelManager.getIns().buildDrops(null);
            facade.sendNotification("cmdCreateBattle",_levelParam);
            _levelParam = null;
            return;
         }
         if(_levelParam.isPetPk)
         {
            facade.sendNotification("cmdCreateBattle",_levelParam);
            return;
         }
         if(_levelParam.isUnionBoss)
         {
            facade.sendNotification("cmdCreateBattle",_levelParam);
            return;
         }
         if(_levelParam.isWorldBoss)
         {
            facade.sendNotification("cmdCreateBattle",_levelParam);
            return;
         }
         if(_levelParam.isPvPRobot)
         {
            facade.sendNotification("cmdCreateBattle",_levelParam);
            return;
         }
         if(_levelParam.isPvPVideo)
         {
            facade.sendNotification("cmdCreateBattle",_levelParam);
            return;
         }
         if(_levelParam.isVideo)
         {
            facade.sendNotification("cmdCreateBattle",_levelParam);
            return;
         }
         if(_levelParam.Config.countdownMode > 0)
         {
            rout = "scene.demonTowerHandler.beginChallenge";
            param = {"type":TowerModelManager.getIns().type};
            req = new RequestVO(rout,param,null,function(param1:Object):void
            {
               var _loc2_:DisplayObject = null;
               if(param1.code == 200)
               {
                  facade.sendNotification("CMD_CONSUME_ITEM",param1);
                  facade.sendNotification("cmdCreateBattle",_levelParam);
               }
               else
               {
                  ApplicationFacade.getInstance().sendNotification("nfLoadingAssetscomplete");
                  CommandModelManager.gtoToLastTown();
                  _loc2_ = CreateComponent.createTopAutoWarnBar(param1.error,6);
                  if(_loc2_ && GameData.stage)
                  {
                     GameData.stage.addChild(_loc2_);
                  }
               }
            });
            facade.sendNotification("cmdRequestServer",req);
            return;
         }
         if(_levelParam.Config.isNewSkyTree())
         {
            rout = "scene.copyHandler.beginDungeonWing";
            param = {};
            req = new RequestVO(rout,param,null,function(param1:Object):void
            {
               var _loc2_:DisplayObject = null;
               if(param1.code == 200)
               {
                  _levelParam.drops = param1.drop;
                  facade.sendNotification("cmdCreateBattle",_levelParam);
               }
               else
               {
                  ApplicationFacade.getInstance().sendNotification("nfLoadingAssetscomplete");
                  CommandModelManager.gtoToLastTown();
                  _loc2_ = CreateComponent.createTopAutoWarnBar(param1.error,6);
                  if(_loc2_ && GameData.stage)
                  {
                     GameData.stage.addChild(_loc2_);
                  }
               }
            });
            facade.sendNotification("cmdRequestServer",req);
            return;
         }
         if(_levelParam.Config.isChapter())
         {
            rout = "scene.chapterRoleHandler.beginChapterDungeon";
            param = {"dungeonId":_levelParam.Config.id};
            req = new RequestVO(rout,param,null,function(param1:Object):void
            {
               if(param1.code == 200)
               {
                  facade.sendNotification("cmdCreateBattle",_levelParam);
               }
               else
               {
                  ApplicationFacade.getInstance().sendNotification("nfLoadingAssetscomplete");
                  CommandModelManager.gtoToLastTown();
               }
            });
            facade.sendNotification("cmdRequestServer",req);
            return;
         }
         if(_levelParam.isCard == false)
         {
            if(_levelParam.isMultiplayer == false)
            {
               rout = "scene.copyHandler.createSinglePlayerCopy";
               param = StageDetails.decorateRequest({
                  "mid":_levelParam.Config.id,
                  "costGem":_levelParam.CostGem,
                  "rnd":_levelParam.MyRand
               });
               req = new RequestVO(rout,param,null,onC);
               req.isErrorBack = false;
               facade.sendNotification("cmdRequestServer",req);
            }
            else
            {
               facade.sendNotification("cmdLoginServerTeam",_levelParam.Response);
            }
         }
         else if(_levelParam.isCard && _levelParam.isPreview == false)
         {
            rout = "scene.cardHandler.beginBattle";
            if(_levelParam.cardUserData.type == 2)
            {
               rout = "scene.cardHandler.beginBattleWithTicket";
            }
            param = {"entityId":_levelParam.cardUserData.entityId};
            req = new RequestVO(rout,param,null,onCardBack);
            facade.sendNotification("cmdRequestServer",req);
         }
         else if(_levelParam.isCard && _levelParam.isPreview)
         {
            facade.sendNotification("cmdCreateBattle",_levelParam);
         }
         if(GameFrame.stage)
         {
            GameFrame.stage.focus = null;
         }
      }
      
      private function onCardBack(param1:Object) : void
      {
         if(param1.code != 200)
         {
            facade.sendNotification("cmdGoToTown",UserModelManager.getIns().getLastEnterTown());
            facade.sendNotification("nfLoadingAssetscomplete");
            return;
         }
         UserModelManager.getIns().getCurretPlayerInfo().UpdateEveryDaySetting(param1);
         EveryDaySetting.getIns().initData(param1);
         this.handResponse(param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("cmdCreateBattle",_levelParam);
      }
      
      private function onC(param1:Object) : void
      {
         var _loc3_:DisplayObject;
         var _loc2_:IMediator;
         LocalActivityUI.acceptCreate(param1);
         _loc3_ = null;
         _loc2_ = null;
         if(param1.code != 200)
         {
            facade.sendNotification("cmdGoToTown",UserModelManager.getIns().getLastEnterTown());
            _loc3_ = CreateComponent.createTopAutoWarnBar(param1.error,6);
            if(_loc3_)
            {
               _loc2_ = facade.retrieveMediator("loadingLayer");
               _loc2_.getViewComponent().addChild(_loc3_);
            }
            facade.sendNotification("nfLoadingAssetscomplete");
            EventManager.emit("event_enter_battle_error");
            return;
         }
         _levelParam.ServerRand = param1.rnd;
         this.handResponse(param1);
         try
         {
            new URLLoader().load(new URLRequest("http://127.0.0.1:8000/__zm5sc/ONC_PRE_CREATEBATTLE"));
         }
         catch(ignored1:*)
         {
         }
         try
         {
            if(GameObject.getAllObjs().length > 0)
            {
               GameObject.Clear();
               new URLLoader().load(new URLRequest("http://127.0.0.1:8000/__zm5sc/CLEAR_LEFTOVERS"));
            }
         }
         catch(cleanErr:*)
         {
            try
            {
               new URLLoader().load(new URLRequest("http://127.0.0.1:8000/__zm5sc/CLEARFAIL"));
            }
            catch(ignored3:*)
            {
            }
         }
         facade.sendNotification("cmdCreateBattle",_levelParam);
         try
         {
            new URLLoader().load(new URLRequest("http://127.0.0.1:8000/__zm5sc/ONC_POST_CREATEBATTLE"));
         }
         catch(ignored2:*)
         {
         }
         _levelParam = null;
      }
      
      private function handResponse(param1:Object) : void
      {
         StageDetails.acceptResponse(param1,_levelParam.Config.id);
         var _loc3_:int = 0;
         var _loc2_:int = -1;
         if(param1.hasOwnProperty("count"))
         {
            _loc2_ = int(param1.count);
         }
         if(param1.hasOwnProperty("itemId") && param1.hasOwnProperty("count"))
         {
            _loc3_ = int(param1.itemId);
            if(BagModelManager.getIns().getIsConsumeItemById(_loc3_))
            {
               BagModelManager.getIns().type = "item use";
            }
            else
            {
               BagModelManager.getIns().type = "item common";
            }
            BagModelManager.getIns().removeItemById(_loc3_,_loc2_);
         }
         else if(param1.hasOwnProperty("itemId") == false && param1.hasOwnProperty("count"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().collectPower = _loc2_;
         }
         else if(param1.hasOwnProperty("consume"))
         {
            facade.sendNotification("CMD_CONSUME_ITEM",param1);
         }
         BattleModelManager.getIns().buildDrops(param1.drops);
         BattleModelManager.getIns().buildMonsters(param1.selectMonster);
         if(_levelParam.isPK)
         {
         }
      }
      
      private function onC2(param1:Object) : void
      {
         param1;
      }
   }
}

