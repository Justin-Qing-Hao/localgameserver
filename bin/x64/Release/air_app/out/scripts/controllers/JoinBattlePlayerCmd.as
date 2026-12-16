package controllers
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.container.BattleMapBase;
   import viewers.container.TownBattleMap;
   
   public class JoinBattlePlayerCmd extends SimpleCommand
   {
      
      public function JoinBattlePlayerCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:UserVOBase = null;
         var _loc8_:GameObject = null;
         var _loc10_:Vector.<GameObject> = undefined;
         var _loc14_:Vector.<GameObject> = undefined;
         var _loc2_:GameObject = null;
         var _loc6_:PetUserVO = null;
         var _loc7_:GameObject = null;
         var _loc4_:* = null;
         var _loc9_:Point = null;
         var _loc12_:GameObject = null;
         super.execute(param1);
         var _loc11_:int = int(param1.getBody().num);
         var _loc5_:Boolean = Boolean(param1.getBody().noJoin);
         if(_loc5_)
         {
            if(_loc11_ == 1)
            {
               UserModelManager.getIns().JoinBattle(2,_loc5_);
            }
            else if(_loc11_ == 2)
            {
               UserModelManager.getIns().JoinBattle(1,_loc5_);
            }
            _loc3_ = UserModelManager.getIns().JoinBattle(_loc11_,!_loc5_);
            _loc8_ = GameObject.FindGameObjectByName(_loc3_.userId + "_" + _loc3_.ps);
            if(_loc8_)
            {
               GameFrame.battleModelManager.removeMeHatredEntity(_loc8_);
               _loc8_.Destroy();
            }
            else
            {
               _loc10_ = GameObject.FindGameObjectsWithTag("horse");
               for each(var _loc13_:GameObject in _loc10_)
               {
                  if(_loc13_.name == "horse" + _loc3_.ps)
                  {
                     GameFrame.battleModelManager.removeMeHatredEntity(_loc13_);
                     _loc13_.Destroy();
                  }
               }
            }
            _loc14_ = GameObject.FindGameObjectsWithTag("fairy");
            for each(_loc2_ in _loc14_)
            {
               if(_loc2_.name == "fairy_" + _loc3_.userId + "_" + _loc3_.ps)
               {
                  _loc2_.Destroy();
                  break;
               }
            }
            _loc14_ = GameObject.FindGameObjectsWithTag("pet");
            for each(_loc2_ in _loc14_)
            {
               _loc6_ = _loc2_.userVo as PetUserVO;
               if(_loc6_ && _loc6_.playerUserVo == _loc3_)
               {
                  GameFrame.battleModelManager.removeMeHatredEntity(_loc2_);
                  _loc2_.Destroy();
                  break;
               }
            }
            _loc14_ = GameObject.FindGameObjectsWithTag("magicWeapon");
            for each(_loc2_ in _loc14_)
            {
               if(_loc2_.name == "MagicWeapon_" + _loc3_.userId + "_" + _loc3_.ps)
               {
                  _loc2_.Destroy();
                  break;
               }
            }
            facade.sendNotification("NF_JOIN_BATTLE_PLAYER",{"uvo":_loc3_});
         }
         else
         {
            _loc3_ = UserModelManager.getIns().JoinBattle(_loc11_,!_loc5_);
            if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isP2)
            {
               _loc7_ = GameObject.FindGameObjectByName(_loc3_.userId + "_" + _loc3_.ps);
               if(_loc7_)
               {
                  return;
               }
               try
               {
                  BattleModelManager.getIns().levelInfo.Config.getResurrectionPoint(BattleModelManager.getIns().levelInfo.nowScreen);
               }
               catch(error:Error)
               {
                  SimpleTextLog.getIns().log2(error.message);
               }
               _loc9_ = new Point();
               if(_loc4_)
               {
                  _loc4_.getPos();
               }
               _loc12_ = GameObject.FindGameObjectWithTag("player1");
               if(_loc12_ && _loc12_.isDie == false)
               {
                  _loc9_.x = _loc12_.Position.x;
                  _loc9_.y = _loc12_.Position.y;
               }
               _loc12_ = GameObject.FindGameObjectWithTag("player2");
               if(_loc12_ && _loc12_.isDie == false)
               {
                  _loc9_.x = _loc12_.Position.x;
                  _loc9_.y = _loc12_.Position.y;
               }
               if(BattleMapBase.Ins)
               {
                  if(BattleMapBase.Ins is TownBattleMap)
                  {
                     ModelManager.getIns().lastTownPostion.length = 0;
                  }
                  BattleMapBase.Ins.JoinBattle(_loc3_ as UserVO,_loc9_.x,_loc9_.y);
               }
            }
            facade.sendNotification("NF_JOIN_BATTLE_PLAYER",{"uvo":_loc3_});
         }
      }
   }
}

