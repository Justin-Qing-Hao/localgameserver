package controllers.battle
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ResurrectionPoint;
   import com.wdcgame.engine.model.ReviveParam;
   import flash.geom.Point;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.container.BattleMapBase;
   
   public class RevivePlayerCmd extends SimpleCommand
   {
      
      public static var Sended:Boolean;
      
      private var reviveParam:ReviveParam;
      
      private var hasBack:Boolean;
      
      private var _timeout:int;
      
      public function RevivePlayerCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc7_:RequestVO = null;
         var _loc5_:int = 0;
         if(Sended)
         {
            return;
         }
         Sended = true;
         "CMD_REVIVE_PLAYER";
         reviveParam = param1.getBody() as ReviveParam;
         var _loc2_:String = "scene.copyHandler.resurrect";
         var _loc6_:String = "scene.copyHandler.freeResurrect";
         var _loc3_:String = _loc2_;
         if(reviveParam.Type == 1)
         {
            _loc3_ = _loc6_;
         }
         else
         {
            if(reviveParam.Type == 5)
            {
               success(reviveParam);
               return;
            }
            if(reviveParam.Type == 4)
            {
               success(reviveParam);
               return;
            }
         }
         _loc7_ = new RequestVO(_loc3_,null,backFunction,this.alwayBack);
         var _loc4_:int = 1;
         if(reviveParam.reviveP == 0 && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc4_ = 2;
            if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isP2 == false)
            {
               _loc4_ = 1;
            }
            if(GameFrame.battleModelManager.levelInfo && _loc4_ == 2)
            {
               _loc5_ = 0;
               while(_loc5_ < GameFrame.battleModelManager.levelInfo.users.length)
               {
                  if(GameFrame.battleModelManager.levelInfo.users[_loc5_].isNotJoinBattle)
                  {
                     _loc4_--;
                  }
                  _loc5_++;
               }
            }
         }
         if(reviveParam.reviveP == 0 && UserModelManager.getIns().getCurretPlayerInfo().pMode == 1)
         {
            reviveParam.SetReviveP(1);
         }
         _loc7_.param = {"num":_loc4_};
         facade.sendNotification("cmdRequestServer",_loc7_);
         _timeout = setTimeout(backFunction10,10000,{"code":500});
      }
      
      private function alwayBack(param1:Object) : void
      {
         clearTimeout(this._timeout);
      }
      
      private function backFunction10(param1:Object) : void
      {
         if(hasBack == false)
         {
            Sended = false;
            if(reviveParam.backFunc != null)
            {
               reviveParam.backCode = param1.code;
               reviveParam.backFunc.call(null);
            }
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         Sended = false;
         hasBack = true;
         if(param1.code == 200)
         {
            facade.sendNotification("CMD_CONSUME_ITEM",param1);
            facade.sendNotification("CMD_GIVE_ITEM",param1);
            facade.sendNotification("UPDATE_ITEM");
            success(reviveParam);
            facade.removeMediator("ResurrectionViewMediator");
            UserModelManager.getIns().getCurretPlayerInfo().UpdateEveryDaySetting(param1);
         }
         if(reviveParam.backFunc != null)
         {
            reviveParam.backCode = param1.code;
            reviveParam.error = param1.error;
            reviveParam.backFunc.call(null);
         }
         clearTimeout(_timeout);
      }
      
      private function success(param1:ReviveParam) : void
      {
         var _loc3_:UserVO = null;
         var _loc2_:UserVO = null;
         var _loc8_:int = 0;
         var _loc4_:GameObject = null;
         var _loc6_:int = 0;
         _loc6_ = 0;
         Sended = false;
         BattleModelManager.getIns().levelInfo.Revive();
         if(GameFrame.battleModelManager.levelInfo.isMultiplayer)
         {
            _loc3_ = UserModelManager.getIns().playerUserVo1;
            _loc8_ = 0;
            while(_loc8_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc2_ = GameFrame.battleModelManager.levelInfo.users[_loc8_] as UserVO;
               if(_loc2_)
               {
                  if(_loc3_.userId == _loc2_.userId)
                  {
                     _loc3_ = _loc2_;
                     break;
                  }
               }
               _loc8_++;
            }
            facade.sendNotification("qcSendKey",{
               "keyCode":84,
               "down":1,
               "objs":[{
                  "revive":true,
                  "uid":_loc3_.Id,
                  "teamPs":_loc3_.teamPs
               }]
            });
            return;
         }
         GameFrame.battleModelManager.levelInfo.isOver = false;
         CommandModelManager.resume();
         var _loc5_:ResurrectionPoint = BattleModelManager.getIns().levelInfo.Config.getResurrectionPoint(BattleModelManager.getIns().levelInfo.nowScreen);
         var _loc7_:Point = _loc5_.getPos();
         if(param1.reviveP == 1)
         {
            if(GameFrame.battleModelManager.levelInfo.isMultiplayer == false)
            {
               _loc3_ = UserVO(GameFrame.battleModelManager.levelInfo.users[0]);
               if(_loc3_)
               {
                  if(GameFrame.battleModelManager.levelInfo.isP2)
                  {
                     _loc4_ = GameObject.FindGameObjectWithTag("player2");
                     if(_loc4_ && _loc4_.isDie == false)
                     {
                        if(!_loc7_)
                        {
                           _loc7_ = new Point();
                        }
                        _loc7_.x = _loc4_.Position.x;
                        _loc7_.y = _loc4_.Position.y;
                     }
                  }
                  reP(_loc3_,_loc7_);
               }
            }
         }
         else if(param1.reviveP == 2)
         {
            _loc3_ = UserVO(GameFrame.battleModelManager.levelInfo.users[1]);
            if(GameFrame.battleModelManager.levelInfo.isP2)
            {
               _loc4_ = GameObject.FindGameObjectWithTag("player1");
               if(_loc4_ && _loc4_.isDie == false)
               {
                  if(!_loc7_)
                  {
                     _loc7_ = new Point();
                  }
                  _loc7_.x = _loc4_.Position.x;
                  _loc7_.y = _loc4_.Position.y;
               }
            }
            reP(_loc3_,_loc7_);
         }
         else if(GameFrame.battleModelManager.levelInfo.Config.countdownMode > 0)
         {
            _loc6_ = 0;
            while(_loc6_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc3_ = UserVO(GameFrame.battleModelManager.levelInfo.users[_loc6_]);
               if(_loc3_.isMe)
               {
                  reP(_loc3_,_loc7_);
               }
               _loc6_++;
            }
         }
         else
         {
            _loc6_ = 0;
            while(_loc6_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc3_ = UserVO(GameFrame.battleModelManager.levelInfo.users[_loc6_]);
               reP(_loc3_,_loc7_);
               _loc6_++;
            }
         }
         BattleMapBase.Ins.AfterReveie();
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

