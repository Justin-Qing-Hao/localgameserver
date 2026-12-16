package controllers.scene
{
   import com.wdcgame.engine.core.GameFrame;
   import com.ywxgame.models.manager.OldPlayerReturnManager;
   import com.ywxgame.models.manager.ScreenManManager;
   import flash.display.Sprite;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.vo.BattleLevelParam;
   import models.vo.GameDataSystemData;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import modules.systemSet.model.SystemVo;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class EnterSceneCmd extends SimpleCommand
   {
      
      private var sceneId:int;
      
      private var userData:Object;
      
      private var pos:String;
      
      public function EnterSceneCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "cmdEnterScene";
         if(param1.getBody().hasOwnProperty("pos"))
         {
            pos = param1.getBody().pos;
         }
         else
         {
            pos = "scnen";
         }
         var _loc2_:int = int(param1.getBody().sceneId);
         ScreenManManager.getIns().setSceneId(_loc2_);
         if(GameData.isDevelopLocal)
         {
            var offlineSceneBattle:BattleLevelParam = GameFrame.battleModelManager ? GameFrame.battleModelManager.levelInfo as BattleLevelParam : null;
            if(offlineSceneBattle && !offlineSceneBattle.isOut && !offlineSceneBattle.isSettle)
            {
               offlineSceneBattle.save["_offlineEnterSceneBody"] = param1.getBody();
               if(!offlineSceneBattle.save["_offlineExitArgs"])
               {
                  offlineSceneBattle.save["_offlineExitArgs"] = [null,null,-1,true,false];
               }
               if(!offlineSceneBattle.save["_offlineRequestPending"])
               {
                  facade.sendNotification("cmdExitBattleServer",{
                     "gate":null,
                     "result":null
                  });
               }
               return;
            }
            if(this.getTopLayer())
            {
               this.getTopLayer().graphics.clear();
               this.getTopLayer().mouseEnabled = false;
            }
            if(GameData.stage)
            {
               GameData.stage.mouseChildren = true;
            }
            var offlineSceneRequest:RequestVO = new RequestVO("scene.userHandler.enterScene",{"sceneId":_loc2_},null,onBack);
            offlineSceneRequest.isErrorBack = false;
            facade.sendNotification("cmdRequestServer",offlineSceneRequest);
            return;
         }
         if(this.getTopLayer())
         {
            this.getTopLayer().graphics.beginFill(0,0);
            this.getTopLayer().graphics.drawRect(0,0,940,590);
            this.getTopLayer().graphics.endFill();
         }
         var _loc3_:RequestVO = new RequestVO("scene.userHandler.enterScene",{"sceneId":_loc2_},onBack);
         facade.sendNotification("cmdRequestServer",_loc3_);
         this.createActivityOpen();
      }
      
      public function getTopLayer() : Sprite
      {
         var _loc1_:IMediator = facade.retrieveMediator("topLayer");
         if(_loc1_)
         {
            return _loc1_.getViewComponent() as Sprite;
         }
         return null;
      }
      
      private function onBack(param1:Object) : void
      {
         if(param1 && param1.code == 200)
         {
            facade.sendNotification("CMD_WANT_GO_WHERE",null,pos);
         }
         else if(GameData.isDevelopLocal)
         {
            CreateComponent.createAutoWarnBar("切换地图失败，请重试");
         }
         if(this.getTopLayer())
         {
            this.getTopLayer().graphics.clear();
         }
      }
      
      private function createActivityOpen() : void
      {
         var _loc1_:Array = null;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:Object = null;
         var _loc5_:SystemVo = GameDataSystemData.systemData.readSo();
         var _loc4_:String = DateModelManager.getIns().getYearMonthDate(GameData.serverTime);
         var _loc2_:* = _loc5_.openActivityDate != _loc4_;
         var _loc3_:int = UserModelManager.getIns().playerUserVo1.level;
         if(_loc2_)
         {
            _loc1_ = CommonConfig.popupActivity.split(";");
            _loc8_ = int(_loc1_[0]);
            _loc7_ = int(_loc1_[1]);
            if(_loc8_ == 1 && _loc3_ >= _loc7_)
            {
               _loc5_.openActivityDate = _loc4_;
               GameDataSystemData.systemData.writeSo(_loc5_);
               facade.sendNotification("CMD_CREATE_MODULE",null,"activity");
            }
         }
         if(OldPlayerReturnManager.getIns().isAutoReward)
         {
            _loc6_ = ItemVoManager.getIns().getConfigVoById(1,"OldPlayerReturn");
            if(_loc3_ >= _loc6_.roleLevel)
            {
               facade.sendNotification("CMD_CREATE_MODULE",0,"oldPlayerReturn");
            }
         }
      }
   }
}

