package controllers.battle
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.EveryWeekSetting;
   import models.configs.DungeonGradeConfigVO;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.proxys.DungeonGradeProxy;
   import models.proxys.NewBattleHander;
   import models.vo.GateWayParam;
   import models.vo.LevelResultParam;
   import models.vo.UserVO;
   import modules.unionWar.model.UnionWarManager;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import xingdou.MazeDungeonManager;
   
   public class EnterGatewayCmd extends SimpleCommand
   {
      
      private var resultXd:LevelResultParam;
      
      public function EnterGatewayCmd()
      {
         super();
         "CMDenterGateway";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc12_:DungeonGradeConfigVO = null;
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         var _loc10_:int = 0;
         var _loc13_:UserVO = null;
         var _loc15_:Number = NaN;
         var _loc8_:Boolean = false;
         var _loc14_:LevelResultParam = null;
         var _loc11_:int = 0;
         var _loc9_:int = 0;
         _loc14_ = null;
         Unify.sendNotification("CLOSE_MODULE",null);
         SimpleTextLog.getIns().log("BattleConst.ENTER_GATEWAY");
         var _loc6_:GateWayParam = param1.getBody() as GateWayParam;
         if(!_loc6_)
         {
            throw new NullError();
         }
         var _loc4_:LevelConfigVO = GameFrame.battleModelManager.levelInfo.Config;
         if(_loc4_.islh())
         {
            if(_loc6_.type == 1)
            {
               NewBattleHander.getIns().quit();
            }
            else if(_loc6_.type == 2)
            {
               NewBattleHander.getIns().next(_loc6_);
            }
            return;
         }
         if(_loc4_.isUnionWar())
         {
            if(_loc6_.type == 1)
            {
               UnionWarManager.getIns().quit(true);
            }
            return;
         }
         if(_loc4_.closeType == 0 && _loc6_.type == 1)
         {
            CommandModelManager.exitBattle();
            return;
         }
         _loc11_ = GameFrame.time;
         _loc9_ = GameFrame.battleModelManager.hitComboMax;
         if(_loc4_.closeType == 4 || _loc4_.closeType == 5)
         {
            resultXd = new LevelResultParam(true,_loc11_,_loc9_,0,0,0,_loc4_.id,0,GameFrame.battleModelManager.useMagicWeaponCnt,GameFrame.battleModelManager.killMonsterCnt,GameFrame.battleModelManager.useBossCardCnt,"gate");
            resultXd.starInfo = 0;
            resultXd.isXingDou = true;
            GameFrame.current.Stop();
            MazeDungeonManager.getIns().FinishBattle(true,_loc11_,onCompleteMazeDun);
            return;
         }
         var _loc5_:int = 0;
         if(GameFrame.battleModelManager.levelInfo.isMultiplayer)
         {
            _loc5_ = 5;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.isHalo())
         {
            if(_loc6_.otherData && _loc6_.otherData.hasOwnProperty("win"))
            {
               if(_loc6_.otherData.win)
               {
                  _loc5_ = 5;
               }
               else
               {
                  _loc5_ = 4;
               }
            }
         }
         var _loc16_:int = GameFrame.battleModelManager.levelInfo.Config.id;
         if(_loc6_.type == 1)
         {
            _loc12_ = DungeonGradeProxy.getConfigById(_loc16_);
            _loc7_ = 0;
            _loc2_ = 0;
            if(_loc12_.star_complete > 0)
            {
               _loc7_ = 1;
               _loc2_ |= 1;
            }
            if(_loc11_ <= _loc12_.star_time && _loc12_.star_time > 0)
            {
               _loc7_++;
               _loc2_ |= 2;
            }
            if(_loc9_ >= _loc12_.star_hitCombo && _loc12_.star_hitCombo > 0)
            {
               _loc7_++;
               _loc2_ |= 8;
            }
            if(_loc12_.star_hpPercent > 0)
            {
               _loc3_ = 0;
               _loc10_ = 0;
               while(_loc10_ < GameFrame.battleModelManager.levelInfo.users.length)
               {
                  _loc13_ = GameFrame.battleModelManager.levelInfo.users[_loc10_] as UserVO;
                  if(_loc13_ && _loc13_.isNotJoinBattle == false)
                  {
                     _loc15_ = _loc13_.hp / _loc13_.allhpMax;
                     if(_loc15_ > _loc3_)
                     {
                        _loc3_ = _loc15_;
                     }
                  }
                  _loc10_++;
               }
               Debug.Log("hpper=" + _loc3_);
               if(_loc3_ >= _loc12_.star_hpPercent)
               {
                  _loc7_++;
                  _loc2_ |= 4;
               }
            }
            _loc8_ = true;
            if(_loc6_.otherData && _loc6_.otherData.hasOwnProperty("win"))
            {
               _loc8_ = Boolean(_loc6_.otherData.win);
            }
            _loc14_ = new LevelResultParam(_loc8_,_loc11_,_loc9_,_loc3_,0,_loc7_,_loc16_,_loc5_,GameFrame.battleModelManager.useMagicWeaponCnt,GameFrame.battleModelManager.killMonsterCnt,GameFrame.battleModelManager.useBossCardCnt,"gate");
            _loc14_.starInfo = _loc2_;
            facade.sendNotification("cmdMissionComplete",_loc14_);
         }
         else if(_loc6_.type == 11)
         {
            _loc11_ = GameFrame.time;
            _loc9_ = GameFrame.battleModelManager.hitComboMax;
            _loc14_ = new LevelResultParam(true,_loc11_,_loc9_,_loc6_.otherData.grade,0,0,_loc16_,_loc5_,GameFrame.battleModelManager.useMagicWeaponCnt,GameFrame.battleModelManager.killMonsterCnt,GameFrame.battleModelManager.useBossCardCnt,"gate");
            _loc14_.starInfo = _loc2_;
            facade.sendNotification("cmdMissionComplete",_loc14_);
         }
         else if(_loc6_.type == 2 || _loc6_.type == 6)
         {
            if(_loc4_.isPetForest())
            {
               UserModelManager.getIns().setPetForestPos(_loc6_.whoPos);
            }
            facade.sendNotification("CMD_EXIT_BATTLE_TO_OTHER_BATTLE_SERVER",_loc6_);
         }
         else if(_loc6_.type == -1)
         {
            CommandModelManager.goToTown(2);
            CommandModelManager.exitBattle();
         }
         else if(_loc6_.type == 5)
         {
            CommandModelManager.exitBattle();
            CommandModelManager.goToTown(_loc6_.battleId);
         }
      }
      
      private function onCompleteMazeDun(param1:Object) : void
      {
         resultXd.data = {};
         for(var _loc3_:String in param1)
         {
            resultXd.data[_loc3_] = param1[_loc3_];
         }
         var _loc2_:LevelConfigVO = GameFrame.battleModelManager.levelInfo.Config;
         if(_loc2_ && _loc2_.isEnd == 1)
         {
            EveryWeekSetting.getIns().initData(param1);
            facade.sendNotification("NF_UPDATE_COIN_STRENGTH");
         }
         MazeDungeonManager.getIns().Request("scene.mazeHandler.getRewardList",null,onGetRewardListBack);
         param1;
      }
      
      private function onGetRewardListBack(param1:Object) : void
      {
         param1;
         for(var _loc2_:String in param1)
         {
            resultXd.data[_loc2_] = param1[_loc2_];
         }
         facade.sendNotification("CMD_GAMEOVER",resultXd);
      }
   }
}

