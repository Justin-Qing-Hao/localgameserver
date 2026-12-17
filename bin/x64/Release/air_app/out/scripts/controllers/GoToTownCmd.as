package controllers
{
   import localfix.LocalDailyUI;
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.proxys.NewBattleHander;
   import models.vo.BattleLevelParam;
   import models.vo.TownParam;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GoToTownCmd extends ModuleCommand
   {
      
      private var tp:TownParam;
      
      public function GoToTownCmd()
      {
         super();
         "cmdGoToTown";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = null;
         super.execute(param1);
         tp = param1.getBody() as TownParam;
         if(!tp)
         {
            throw new Error("非TownParam格式");
         }
         if(tp.IsTownCity())
         {
            facade.sendNotification("nfLoadingAssets",[0,0,0]);
            _loc2_ = {
               "x":112,
               "y":432
            };
            if(tp.Id != 5)
            {
               _loc2_ = {
                  "x":528,
                  "y":464
               };
            }
            facade.sendNotification("CMD_EnterTownCity",{
               "op":1,
               "param":{
                  "mapId":tp.bId,
                  "pos":_loc2_
               },
               "callBack":onCallBack
            });
            return;
         }
         GameData.playerIsInTown = true;
         UserModelManager.getIns().enterTown(tp);
         UserModelManager.getIns().currentSceneId = tp.sceneConfig.id;
         enterSceneid();
         facade.sendNotification("nfGoToTown",tp);
         if(tp.onOpenNextAc > 0)
         {
            if(tp.onOpenNextAc == 1)
            {
               if(!LocalDailyUI.interceptModule("nineTower"))
               {
                  ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"nineTower");
               }
            }
            else if(tp.onOpenNextAc == 5)
            {
               if(!LocalDailyUI.interceptModule("tenYama"))
               {
                  ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"tenYama");
               }
            }
            else if(tp.onOpenNextAc == 7)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE","nianShou","activityAlone");
            }
            else if(tp.onOpenNextAc == 2)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"arena");
            }
            else if(tp.onOpenNextAc == 6)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"arenaPet");
            }
            else if(tp.onOpenNextAc == 10)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"petTower");
            }
            else if(tp.onOpenNextAc == 3)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"cardFightRank");
            }
            else if(tp.onOpenNextAc == 4)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"cardHouse");
            }
            else if(tp.onOpenNextAc == 8)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"pvpMatch");
            }
            else if(tp.onOpenNextAc == 9)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"starMaze");
            }
            else if(tp.onOpenNextAc == 11)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"tongtianRiver");
            }
            else if(tp.onOpenNextAc == 12)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"demonTower");
            }
            else if(tp.onOpenNextAc == 13)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"teamThree");
            }
            else if(tp.onOpenNextAc == 14)
            {
               ApplicationFacade.getInstance().sendNotification("SHOW_PET_WORLD");
            }
            else if(tp.onOpenNextAc == 15)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"chapterRole");
            }
            else if(tp.onOpenNextAc == 16)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"relicTreasure");
            }
            else if(tp.onOpenNextAc == 17)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",NewBattleHander.getIns().getType(),"cyclicTrial");
            }
            else if(tp.onOpenNextAc == 18)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE","match","petWar");
            }
            else if(tp.onOpenNextAc == 19)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE","map","unionWar");
            }
         }
      }
      
      private function enterSceneid() : void
      {
         var _loc1_:int = tp.sceneConfig.id;
         ApplicationFacade.getInstance().sendNotification("cmdEnterScene",{"sceneId":_loc1_});
         GameData.playerIsInTown = true;
         UserModelManager.getIns().currentSceneId = _loc1_;
      }
      
      private function onCallBack(param1:Object) : void
      {
         var _loc3_:LevelConfigVO = null;
         var _loc2_:BattleLevelParam = null;
         if(param1.code == 200)
         {
            enterSceneid();
            UserModelManager.getIns().enterTown(tp);
            _loc3_ = LevelModelManager.getIns().getLevelByID(tp.bId);
            _loc2_ = new BattleLevelParam(_loc3_,1,UserModelManager.getIns().getCurretPlayerInfo().pMode == 2,false,null);
            _loc2_.addUservo(UserModelManager.getIns().playerUserVo1,false);
            if(_loc3_.id == 2201)
            {
            }
            if(UserModelManager.getIns().playerUserVo2)
            {
               _loc2_.addUservo(UserModelManager.getIns().playerUserVo2,false);
            }
            BattleModelManager.getIns().setCurrentLevelInfo(_loc2_);
            if(tp.IsTownCity())
            {
               facade.sendNotification("cmdGoInTownCity",_loc2_);
            }
         }
         else
         {
            facade.sendNotification("nfLoadingAssetscomplete");
            CommandModelManager.goToWorld();
         }
      }
   }
}

