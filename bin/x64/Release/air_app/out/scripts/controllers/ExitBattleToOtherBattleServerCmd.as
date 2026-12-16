package controllers
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.net.AssetManager;
   import localfix.LocalDailyUI;
   import localfix.LocalDemonTowerUI;
   import models.GameData;
   import models.managers.CommandModelManager;
   import models.managers.DragonBoneManager;
   import models.managers.TowerModelManager;
   import models.managers.UserModelManager;
   import models.vo.BattleLevelParam;
   import models.vo.GateWayParam;
   import modules.maxYearTogether.view.MaxYTPixiuMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ExitBattleToOtherBattleServerCmd extends SimpleCommand
   {
      
      private var p:GateWayParam;
      
      public function ExitBattleToOtherBattleServerCmd()
      {
         super();
         "CMD_EXIT_BATTLE_TO_OTHER_BATTLE_SERVER";
      }
      
      override public function execute(param1:INotification) : void
      {
         if(LocalDemonTowerUI.transition(param1,this.execute))
         {
            return;
         }
         if(LocalDailyUI.transition(param1))
         {
            return;
         }
         var _loc3_:Boolean = false;
         var _loc2_:LevelConfigVO = null;
         super.execute(param1);
         p = param1.getBody() as GateWayParam;
         AssetManager.getIns().clearBattle();
         if(p.type == 6)
         {
            GameFrame.battleModelManager.removeMonsterResource();
            GameFrame.battleModelManager.removeMapResource();
            CommandModelManager.exitBattle(p);
            DragonBoneManager.getIns().clear();
            TowerModelManager.getIns().toNext();
         }
         else
         {
            _loc2_ = LevelModelManager.getIns().getLevelByID(p.battleId);
            if(_loc2_)
            {
               _loc3_ = UserModelManager.getIns().getCanEnterLevel(_loc2_,true,true);
               if(!_loc3_)
               {
                  return;
               }
            }
            var portalBattle:BattleLevelParam = GameFrame.battleModelManager ? GameFrame.battleModelManager.levelInfo as BattleLevelParam : null;
            if(GameData.isDevelopLocal && portalBattle && !portalBattle.isOut && !portalBattle.isSettle)
            {
               portalBattle.save["_offlinePortalGate"] = p;
               CommandModelManager.exitBattle(p);
               return;
            }
            CommandModelManager.exitBattle(p);
            onResponse();
         }
      }
      
      private function onResponse() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = UserModelManager.getIns().getCanEnterLevel(GameFrame.battleModelManager.levelInfo.Config,true,true);
         if(!_loc3_)
         {
            return;
         }
         var _loc4_:BattleLevelParam = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
         if(_loc4_.Config.isTryPlay)
         {
            CommandModelManager.gotoTry(_loc4_.otherData.charId);
         }
         else if(_loc4_.Config.isHetiBattle())
         {
            MaxYTPixiuMediator.gotoBattle(p.battleId);
         }
         else
         {
            CommandModelManager.goToBattle(p.battleId,_loc4_.Pmode,_loc4_.isMultiplayer,_loc4_.Lev,null,p.bids);
         }
         var _loc1_:BattleLevelParam = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
         if(_loc1_)
         {
            if(_loc4_.Config.id == 62 && _loc1_.Config.id == 1076)
            {
               _loc1_.otherData = _loc4_.otherData;
            }
            _loc2_ = true;
            if(p && this.p.type == 4)
            {
               _loc2_ = true;
            }
            if(_loc2_)
            {
               _loc1_.useMagicWeaponCnt = _loc4_.useMagicWeaponCnt;
               _loc1_.killMonsterCnt = _loc4_.killMonsterCnt;
               _loc1_.hitComboMax = _loc4_.hitComboMax;
               _loc1_.useBossCardCnt = _loc4_.useBossCardCnt;
            }
         }
      }
   }
}

