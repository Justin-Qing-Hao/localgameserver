package controllers.battle
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ResurrectionPoint;
   import com.wdcgame.engine.model.ReviveParam;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.BagModelManager;
   import flash.geom.Point;
   import localfix.LocalStarMazeUI;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.container.BattleMapBase;
   import xingdou.MazeDungeonManager;
   
   public class ReviveMzePlayerCmd extends SimpleCommand
   {
      
      public static var Sended:Boolean;
      
      private var reviveParam:ReviveParam;
      
      private var hasBack:Boolean;
      
      public function ReviveMzePlayerCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(LocalStarMazeUI.reviveGate())
         {
            return;
         }
         var _loc2_:int = 0;
         var _loc4_:String = null;
         var _loc9_:int = 0;
         var _loc12_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:ReviveParam = null;
         if(Sended)
         {
         }
         var _loc6_:Boolean = GameFrame.battleModelManager.getMeAllRoleDead();
         SimpleTextLog.getIns().log2("alld=" + _loc6_);
         if(!_loc6_)
         {
            return;
         }
         CommandModelManager.pause();
         Sended = true;
         "CMD_REVIVE_MAZE_PLAYER";
         reviveParam = param1.getBody() as ReviveParam;
         var _loc8_:int = -1;
         var _loc5_:int = MazeDungeonManager.getIns().users[0].charId;
         var _loc11_:Number = 0;
         var _loc10_:Boolean = MazeDungeonManager.getIns().HasReviveItem(_loc5_);
         SimpleTextLog.getIns().log2("有复活神器=" + _loc10_,"可以复活次数=" + _loc8_);
         if(_loc8_ < 0)
         {
         }
         if(_loc6_)
         {
            _loc2_ = 0;
            _loc5_ = MazeDungeonManager.getIns().users[0].charId;
            _loc10_ = MazeDungeonManager.getIns().HasReviveItem(_loc5_);
            _loc11_ = MazeDungeonManager.getIns().getReviveItemId(_loc5_);
            if(_loc10_ && MazeDungeonManager.getIns().users[0].isNotJoinBattle == false)
            {
               reviveParam.SetReviveP(1);
               _loc2_++;
            }
            if(MazeDungeonManager.getIns().users.length > 1)
            {
               _loc5_ = MazeDungeonManager.getIns().users[1].charId;
               _loc10_ = MazeDungeonManager.getIns().HasReviveItem(_loc5_);
               _loc11_ = MazeDungeonManager.getIns().getReviveItemId(_loc5_);
               if(_loc10_ && MazeDungeonManager.getIns().users[1].isNotJoinBattle == false)
               {
                  reviveParam.SetReviveP(2);
                  _loc2_++;
               }
            }
            if(_loc2_ > 0)
            {
               _loc10_ = true;
            }
            if(_loc2_ >= 2)
            {
               reviveParam.SetReviveP(0);
            }
         }
         if(!_loc10_ && (_loc8_ > 0 || _loc8_ == -1))
         {
            _loc4_ = "scene.copyHandler.resurrect";
            _loc9_ = 0;
            _loc12_ = 0;
            while(_loc12_ < MazeDungeonManager.getIns().users.length)
            {
               if(MazeDungeonManager.getIns().users[_loc12_].isNotJoinBattle == false)
               {
                  _loc9_++;
               }
               _loc12_++;
            }
            _loc7_ = BagModelManager.getIns().getUseItemNumById(101001001);
            SimpleTextLog.getIns().log2("背包中还魂数=" + _loc7_,"需要数量=" + _loc9_);
            if(_loc7_ >= _loc9_)
            {
               GameFrame.battleModelManager.levelInfo.isReviving = true;
               _loc3_ = new ReviveParam(true,_loc9_ == 2,false,101001001,_loc9_,_loc8_,false,false);
               facade.sendNotification("CMD_CREATE_RESURRECTION",_loc3_);
               return;
            }
         }
         if(_loc8_ == 0 || _loc10_ == false)
         {
            if(_loc6_)
            {
               CommandModelManager.failXingDou();
            }
            else
            {
               Sended = false;
            }
            return;
         }
         if(_loc10_)
         {
            MazeDungeonManager.getIns().Resurrect(backFunction,_loc11_);
         }
      }
      
      private function onCompleteMazeDun(param1:Object) : void
      {
         param1;
      }
      
      private function backFunction(param1:Object) : void
      {
         Sended = false;
         hasBack = true;
         if(param1.code == 200)
         {
            success(reviveParam);
         }
         if(reviveParam.backFunc != null)
         {
            reviveParam.backCode = param1.code;
            reviveParam.backFunc.call(null);
         }
      }
      
      private function success(param1:ReviveParam) : void
      {
         var _loc2_:UserVO = null;
         var _loc3_:GameObject = null;
         var _loc5_:int = 0;
         Sended = false;
         CommandModelManager.resume();
         GameFrame.battleModelManager.levelInfo.isOver = false;
         var _loc4_:ResurrectionPoint = BattleModelManager.getIns().levelInfo.Config.getResurrectionPoint(BattleModelManager.getIns().levelInfo.nowScreen);
         var _loc6_:Point = _loc4_.getPos();
         BattleModelManager.getIns().levelInfo.Revive();
         if(param1.reviveP == 1)
         {
            _loc2_ = UserVO(GameFrame.battleModelManager.levelInfo.users[0]);
            if(GameFrame.battleModelManager.levelInfo.isP2)
            {
               _loc3_ = GameObject.FindGameObjectWithTag("player2");
               if(_loc3_ && _loc3_.isDie == false)
               {
                  _loc6_.x = _loc3_.Position.x;
                  _loc6_.y = _loc3_.Position.y;
               }
            }
            reP(_loc2_,_loc6_);
         }
         else if(param1.reviveP == 2)
         {
            _loc2_ = UserVO(GameFrame.battleModelManager.levelInfo.users[1]);
            if(GameFrame.battleModelManager.levelInfo.isP2)
            {
               _loc3_ = GameObject.FindGameObjectWithTag("player1");
               if(_loc3_ && _loc3_.isDie == false)
               {
                  _loc6_.x = _loc3_.Position.x;
                  _loc6_.y = _loc3_.Position.y;
               }
            }
            reP(_loc2_,_loc6_);
         }
         else
         {
            _loc5_ = 0;
            while(_loc5_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc2_ = UserVO(GameFrame.battleModelManager.levelInfo.users[_loc5_]);
               if(_loc2_)
               {
                  reP(_loc2_,_loc6_);
               }
               _loc5_++;
            }
         }
      }
      
      private function reP(param1:UserVO, param2:Point) : void
      {
         param1.Init();
         if(param2)
         {
            param1.x = param2.x;
            param1.y = param2.y;
         }
         BattleMapBase.Ins.Reveie(param1);
      }
   }
}

