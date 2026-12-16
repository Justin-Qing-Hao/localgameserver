package controllers.battle
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.ReviveParam;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.BagModelManager;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.vo.BattleLevelParam;
   import models.vo.UserVO;
   import models.vo.module.MallVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ContinueGameCmd extends SimpleCommand
   {
      
      public function ContinueGameCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc10_:MallVo = null;
         var _loc6_:Boolean = false;
         var _loc13_:UserVO = null;
         var _loc11_:int = 0;
         var _loc14_:int = 0;
         var _loc12_:Boolean = false;
         var _loc17_:Boolean = false;
         var _loc2_:ReviveParam = null;
         var _loc4_:UserVO = param1.getBody() as UserVO;
         "CMD_CONTINUE_GAME";
         var _loc5_:BattleLevelParam = BattleModelManager.getIns().levelInfo as BattleLevelParam;
         var _loc16_:Boolean = false;
         if(BattleModelManager.getIns().levelInfo.isMultiplayer == false && _loc4_)
         {
         }
         var _loc15_:Boolean = true;
         var _loc9_:int = 1;
         if(GameFrame.battleModelManager.levelInfo.isP2)
         {
            _loc9_ = 2;
            _loc8_ = 0;
            while(_loc8_ < _loc5_.users.length)
            {
               if(_loc5_.users[_loc8_] && _loc5_.users[_loc8_].isNotJoinBattle)
               {
                  _loc9_--;
               }
               _loc8_++;
            }
         }
         if(GameFrame.battleModelManager.levelInfo.isMultiplayer && _loc4_)
         {
            _loc9_ = 1;
         }
         if(_loc5_.Config.canVipResurrection)
         {
            _loc15_ = ModelManager.getFreeResurrection() >= 1;
         }
         if(_loc15_ == false)
         {
            _loc15_ = true;
            _loc7_ = BagModelManager.getIns().getUseItemNumById(101001001);
            Debug.Log("背包中还魂数=" + _loc7_,"需要数量=" + _loc9_);
            _loc9_ = Math.min(_loc7_,_loc9_);
            if(_loc7_ < 1)
            {
               _loc15_ = false;
            }
         }
         if(_loc5_.isQc || _loc5_.isXzQc || _loc5_.isPvP)
         {
            _loc15_ = false;
         }
         var _loc3_:Boolean = false;
         if(_loc15_ == false && _loc16_ == false)
         {
            _loc10_ = ModelManager.getShopPropItem(101001001);
            _loc9_ = 1;
            if(GameFrame.battleModelManager.levelInfo.isP2)
            {
               _loc9_ = 2;
               _loc8_ = 0;
               while(_loc8_ < _loc5_.users.length)
               {
                  if(_loc5_.users[_loc8_] && _loc5_.users[_loc8_].isNotJoinBattle)
                  {
                     _loc9_--;
                  }
                  _loc8_++;
               }
            }
            if(GameFrame.battleModelManager.levelInfo.isMultiplayer && _loc4_)
            {
               _loc9_ = 1;
            }
            _loc6_ = int(_loc10_.consume_count) * _loc9_ > UserModelManager.getIns().getCurretPlayerInfo().pointTicket;
            if(_loc5_.isQc || _loc5_.isXzQc || _loc5_.isPvP)
            {
               _loc6_ = true;
            }
            if(_loc6_)
            {
               Debug.Log("没钱");
               if(BattleModelManager.getIns().levelInfo.isMultiplayer)
               {
                  _loc11_ = 0;
                  while(_loc11_ < GameFrame.battleModelManager.levelInfo.users.length)
                  {
                     _loc13_ = GameFrame.battleModelManager.levelInfo.users[_loc11_] as UserVO;
                     if(_loc13_ && _loc13_.isMe && _loc13_.isDie)
                     {
                        ApplicationFacade.getInstance().sendNotification("qcSendKey",{
                           "keyCode":84,
                           "down":1,
                           "objs":[{
                              "dead":true,
                              "teamPs":_loc13_.teamPs
                           }]
                        });
                     }
                     _loc11_++;
                  }
                  return;
               }
               CommandModelManager.missionCompleteFail("continuegame");
               return;
            }
            _loc9_ = 1;
            if(GameFrame.battleModelManager.levelInfo.isP2)
            {
               _loc9_ = 2;
               _loc8_ = 0;
               while(_loc8_ < _loc5_.users.length)
               {
                  if(_loc5_.users[_loc8_] && _loc5_.users[_loc8_].isNotJoinBattle)
                  {
                     _loc9_--;
                  }
                  _loc8_++;
               }
            }
            if(GameFrame.battleModelManager.levelInfo.isMultiplayer && _loc4_)
            {
               _loc9_ = 1;
            }
            _loc15_ = true;
            _loc3_ = true;
            Debug.Log("有钱 needNum=" + _loc9_);
         }
         if(_loc15_ == false && _loc16_ == false)
         {
            CommandModelManager.missionCompleteFail("continuegame2");
         }
         else
         {
            if(facade.hasMediator("ResurrectionViewMediator"))
            {
               return;
            }
            _loc14_ = GameFrame.battleModelManager.levelInfo.getCanReviveNum();
            SimpleTextLog.getIns().log2("可以复活几次=" + _loc14_);
            if(_loc14_ == 0)
            {
               CommandModelManager.missionCompleteFail("continuegame3");
               return;
            }
            if(ModelManager.getFreeResurrection() > 0)
            {
               _loc12_ = true;
               _loc9_ = ModelManager.getFreeResurrection();
            }
            _loc17_ = GameFrame.battleModelManager.levelInfo.isP2;
            if(_loc15_ == false && _loc16_)
            {
               _loc12_ = false;
               _loc3_ = false;
            }
            _loc5_.isReviving = true;
            _loc2_ = new ReviveParam(true,_loc17_,_loc12_,101001001,_loc9_,_loc14_,_loc3_,_loc16_);
            facade.sendNotification("CMD_CREATE_RESURRECTION",_loc2_);
         }
      }
   }
}

