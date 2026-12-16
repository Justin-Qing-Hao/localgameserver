package controllers.battle.pk
{
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.SimpleTextLog;
   import controllers.battle.qc.QCOnServerFrame;
   import models.managers.CGModelManager;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import models.managers.PetBrawlManager;
   import models.managers.UserModelManager;
   import models.proxys.NewBattleHander;
   import models.vo.RequestVO;
   import modules.unionWar.model.UnionWarManager;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PlayPvpVideoCmd extends SimpleCommand
   {
      
      public static var data:Object;
      
      public static var needPlay:Boolean;
      
      public static var lastFrame:Number;
      
      public function PlayPvpVideoCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:String = null;
         var _loc4_:RequestVO = null;
         var _loc5_:String = null;
         var _loc2_:Object = param1.getBody();
         if(_loc2_)
         {
            _loc3_ = _loc2_.code;
            if(_loc3_.indexOf("rebirth") > -1)
            {
               NewBattleHander.getIns().playVideo(_loc3_);
               return;
            }
            if(_loc3_.indexOf("lw_") > -1)
            {
               UnionWarManager.getIns().playVideo(_loc3_);
               return;
            }
            if(_loc3_.indexOf("petPvp") > -1)
            {
               PetBrawlManager.getIns().playVideo(_loc3_);
               return;
            }
            _loc4_ = new RequestVO("copyReport.copyReportHandler.getReport",{"reportId":_loc3_});
            _loc4_.alwaycallBackFunc = onGetRepot;
            facade.sendNotification("cmdRequestServer",_loc4_);
         }
         else
         {
            _loc5_ = "report-rebirth_111.json";
            _loc5_ = AssetsURL.getAssetsUrl(_loc5_);
            if(_loc5_.indexOf("petArena") > -1 || _loc5_.indexOf("petPvp") > -1)
            {
               AssetManager.getIns().loadAsset(_loc5_,"bytes",onDataLoadComplete3);
            }
            else if(_loc5_.indexOf("rebirth") > -1)
            {
               AssetManager.getIns().loadAsset(_loc5_,"bytes",onDataLoadComplete2);
            }
            else if(_loc5_.indexOf("lw_") > -1)
            {
               AssetManager.getIns().loadAsset(_loc5_,"bytes",onDataLoadComplete4);
            }
            else
            {
               AssetManager.getIns().loadAsset(_loc5_,"bytes",onDataLoadComplete);
            }
         }
      }
      
      private function onGetRepot(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         if(param1.code == 200)
         {
            if(param1.hasOwnProperty("report"))
            {
               if(param1.report.hasOwnProperty("cg") == false)
               {
                  _loc2_ = true;
               }
               else if(param1.report.cg != ModelManager.CurrCg)
               {
                  _loc2_ = true;
               }
            }
         }
         if(_loc2_)
         {
            CreateComponent.createAutoWarnBar("已过期！");
            return;
         }
         if(param1.code == 200)
         {
            this.play(param1);
         }
         else
         {
            CreateComponent.createAutoWarnBar("已过期！");
         }
      }
      
      private function play(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         needPlay = false;
         _loc5_ = 0;
         while(_loc5_ < param1.report.sceneInfo.playerInfo.length)
         {
            _loc3_ = param1.report.sceneInfo.playerInfo[_loc5_];
            if(_loc3_)
            {
               if(_loc3_.hasOwnProperty("pvpSeason") == false)
               {
                  _loc3_.pvpSeason = {
                     "level":1,
                     "score":0
                  };
               }
               _loc3_.isVideo = true;
            }
            _loc5_++;
         }
         param1.report.battleType = int(param1.report.battleType);
         var _loc2_:int = 50040;
         if(param1.report.battleType == 6)
         {
            _loc2_ = 50060;
         }
         else if(param1.report.battleType == 111)
         {
            _loc2_ = int(param1.report.copyId);
         }
         if(param1.report.hasOwnProperty("copyId"))
         {
            _loc2_ = int(param1.report.copyId);
         }
         data = {
            "isRobot":false,
            "roomId":-1,
            "isVideo":true,
            "players":param1.report.sceneInfo.playerInfo,
            "playerInfos":param1.report.sceneInfo.playerInfo,
            "frames":param1.report.frames,
            "dungeonInfo":{},
            "data":{
               "dungeonId":_loc2_,
               "battleType":param1.report.battleType
            },
            "dungeonId":_loc2_
         };
         QCOnServerFrame.BU_Frame = false;
         if(param1.report.battleType == 4)
         {
            if(data.frames && data.frames.length > 0)
            {
               needPlay = true;
               facade.sendNotification("CMD_CREATE_MODULE",null,"pvpMatch");
            }
            else
            {
               CreateComponent.createAutoWarnBar("没战斗内容");
            }
         }
         else if(param1.report.battleType == 6)
         {
            if(data.frames && data.frames.length > 0)
            {
               needPlay = true;
               facade.sendNotification("CMD_LOAD_TEAM_BATTLE_ASSET",data);
            }
            else
            {
               CreateComponent.createAutoWarnBar("没战斗内容");
            }
         }
         else if(param1.report.battleType == 111)
         {
            if(data.frames && data.frames.length > 0)
            {
               needPlay = true;
               _loc4_ = data.frames.length - 1;
               while(_loc4_ >= 0)
               {
                  if(data.frames[_loc4_] == null)
                  {
                     data.frames.splice(_loc4_,1);
                  }
                  _loc4_--;
               }
               data.isSingleVideo = true;
               CommandModelManager.goToBattle(_loc2_,UserModelManager.getIns().getCurretPlayerInfo().pMode,true,1,{"message":data});
            }
            else
            {
               CreateComponent.createAutoWarnBar("没战斗内容");
            }
         }
      }
      
      private function onDataLoadComplete(... rest) : void
      {
         var _loc2_:Object = JSON.parse(rest[0].data);
         this.play(_loc2_);
      }
      
      private function onDataLoadComplete2(... rest) : void
      {
         var _loc2_:Object = JSON.parse(rest[0].data);
         NewBattleHander.getIns().play(_loc2_,false);
      }
      
      private function onDataLoadComplete3(... rest) : void
      {
         var _loc2_:Object = JSON.parse(rest[0].data);
         PetBrawlManager.getIns().play(_loc2_,false,1);
      }
      
      private function onDataLoadComplete4(... rest) : void
      {
         var args:Array = rest;
         var res:Object = JSON.parse(args[0].data);
         if(res.report.hasOwnProperty("cg"))
         {
            CGModelManager.isUse = res.report.cg != ModelManager.CurrCg;
            SimpleTextLog.getIns().log2("onGetRepot cg=",res.report.cg,"isOldcfg=" + CGModelManager.isUse);
            if(CGModelManager.isUse && !CGModelManager.getIns().hasCg(res.report.cg))
            {
               ApplicationFacade.getInstance().sendNotification("nfLoadingAssets",[0,0,0]);
               CGModelManager.getIns().loadCg(res.report.cg,function():void
               {
                  UnionWarManager.getIns().play(res,CGModelManager.isUse);
               });
               return;
            }
         }
      }
   }
}

