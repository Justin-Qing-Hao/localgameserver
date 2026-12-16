package controllers.battle
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ResurrectionPoint;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.container.BattleMapBase;
   
   public class TeamRevivePlayerCmd extends SimpleCommand
   {
      
      public function TeamRevivePlayerCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         success(_loc2_);
      }
      
      private function success(param1:Object) : void
      {
         var _loc3_:UserVO = null;
         var _loc2_:UserVO = null;
         var _loc9_:int = 0;
         var _loc4_:GameObject = null;
         var _loc7_:int = 0;
         if(GameFrame.battleModelManager.levelInfo.isMultiplayer)
         {
            _loc9_ = 0;
            while(_loc9_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc2_ = GameFrame.battleModelManager.levelInfo.users[_loc9_] as UserVO;
               if(_loc2_ && param1.teamPs == _loc2_.teamPs)
               {
                  _loc3_ = _loc2_;
                  break;
               }
               _loc9_++;
            }
         }
         GameFrame.battleModelManager.levelInfo.isOver = false;
         var _loc5_:ResurrectionPoint = BattleModelManager.getIns().levelInfo.Config.getResurrectionPoint(BattleModelManager.getIns().levelInfo.nowScreen);
         var _loc8_:Point = _loc5_.getPos();
         var _loc6_:int = int(GameFrame.battleModelManager.levelInfo.users.length);
         if(_loc6_ > 1)
         {
            _loc7_ = 0;
            while(_loc7_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc2_ = GameFrame.battleModelManager.levelInfo.users[_loc7_] as UserVO;
               if(_loc2_ && _loc2_.isDie == false)
               {
                  _loc4_ = GameFrame.battleModelManager.getEntityByUserVo(_loc2_);
                  if(_loc4_)
                  {
                     _loc8_.x = _loc4_.Position.x;
                     _loc8_.y = _loc4_.Position.y;
                     break;
                  }
               }
               _loc7_++;
            }
         }
         reP(_loc3_,_loc8_);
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

