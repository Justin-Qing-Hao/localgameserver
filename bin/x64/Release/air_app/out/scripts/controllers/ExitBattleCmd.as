package controllers
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.ZSort;
   import models.GameData;
   import models.managers.DragonBoneManager;
   import models.managers.MusicManager;
   import models.vo.BattleLevelParam;
   import models.vo.GateWayParam;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ExitBattleCmd extends ModuleCommand
   {
      
      public function ExitBattleCmd()
      {
         super();
         "cmdExitBattle";
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         var offlineDirectBattle:BattleLevelParam = GameFrame.battleModelManager ? GameFrame.battleModelManager.levelInfo as BattleLevelParam : null;
         if(GameData.isDevelopLocal && offlineDirectBattle && !offlineDirectBattle.isOut && !offlineDirectBattle.isSettle)
         {
            offlineDirectBattle.save["_offlineExitNotification"] = param1.getBody();
            if(!offlineDirectBattle.save["_offlineRequestPending"])
            {
               facade.sendNotification("cmdExitBattleServer",{
                  "gate":param1.getBody(),
                  "result":null
               });
            }
            return;
         }
         SimpleTextLog.getIns().log2("Const.CMD_EXIT_BATTLE");
         facade.removeMediator("Battle");
         MusicManager.getIns().loadBgMenu();
         facade.removeMediator("UIBattleLayerMediator");
         facade.removeMediator("UIBattleTopLayer");
         facade.removeMediator("BattleDebugWindowMediator");
         facade.removeMediator("BuffDebugWindowMediator");
         facade.removeMediator("BattleInfoWindowMediator");
         facade.removeMediator("ResurrectionViewMediator");
         facade.removeMediator("SelectCityViewMediator");
         facade.removeMediator("UnionUIBattleLayerMediator");
         facade.removeMediator("ResurrectionUnionBossViewMediator");
         if(getGame())
         {
            getGame().RemoveBattle();
         }
         var _loc2_:GateWayParam = param1.getBody() as GateWayParam;
         BuffManager.getIns().advanceTime(0);
         if(_loc2_ && !_loc2_.noClearBattleAndSound)
         {
            AssetManager.getIns().clearBattle();
            MusicManager.getIns().clearSoundEffect();
         }
         if(!(_loc2_.type == 4 || _loc2_.type == 3))
         {
            if(_loc2_.deleRes)
            {
               GameFrame.battleModelManager.removeMonsterResource();
               GameFrame.battleModelManager.removeMapResource();
               DragonBoneManager.getIns().clear();
            }
         }
         ZSort.setZ0();
         if(GameFrame.battleModelManager.levelInfo)
         {
            GameFrame.battleModelManager.levelInfo.isOut = true;
         }
         facade.sendNotification("UPDATE_LIGHT_EFFECT");
         facade.sendNotification("IS_SHOW_BUFF",true);
         if(GameData.isRelease == false && GameData.uid == 100)
         {
            AssetManager.getIns().showAllload();
         }
      }
   }
}

