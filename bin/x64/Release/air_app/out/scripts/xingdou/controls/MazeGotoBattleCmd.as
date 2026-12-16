package xingdou.controls
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.wdcgame.engine.model.proxy.DungeonRoleProxy;
   import com.wdcgame.utils.SimpleTextLog;
   import localfix.LocalStarMazeUI;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.vo.BattleLevelParam;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import xingdou.MazeDungeonManager;
   
   public class MazeGotoBattleCmd extends SimpleCommand
   {
      
      private var bparam:BattleLevelParam;
      
      public function MazeGotoBattleCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc9_:* = null;
         var _loc2_:* = null;
         var _loc4_:Vector.<UserVO> = undefined;
         var _loc10_:int = 0;
         var _loc7_:UserVO = null;
         var _loc6_:UserVO = null;
         super.execute(param1);
         if(facade.hasMediator("Battle"))
         {
            CommandModelManager.exitBattle(null,null,0);
         }
         var _loc8_:Object = param1.getBody();
         var _loc5_:LevelConfigVO = MazeDungeonManager.getIns().getLevelByID(_loc8_[1]);
         if(!_loc5_)
         {
            throw new Error("lev=null" + _loc8_[1]);
         }
         bparam = new BattleLevelParam(_loc5_,1,MazeDungeonManager.getIns().users.length == 2,false,null);
         bparam.isXingDou = true;
         LocalStarMazeUI.configure(this.bparam);
         if(!bparam)
         {
            throw new NullError();
         }
         facade.sendNotification("CLOSE_VIEW");
         facade.sendNotification("CMD_CLOSE_MODULE",null,"closeAllModule");
         BattleModelManager.getIns().setCurrentLevelInfo(bparam);
         var _loc11_:Boolean = MazeDungeonManager.getIns().getCanEnterLevel(bparam.Config);
         SimpleTextLog.getIns().log2("canin=" + _loc11_);
         var _loc3_:int = 1;
         if(_loc11_)
         {
            _loc4_ = MazeDungeonManager.getIns().users;
            if(_loc4_ && _loc4_.length > 0)
            {
               _loc10_ = 0;
               while(_loc10_ < _loc4_.length)
               {
                  bparam.addUservo(_loc4_[_loc10_],false);
                  _loc10_++;
               }
            }
            else
            {
               _loc7_ = getP1(UserModelManager.getIns().playerUserVo1);
               _loc6_ = getP1(UserModelManager.getIns().playerUserVo2);
               bparam.addUservo(_loc7_,false);
               bparam.addUservo(_loc6_,false);
            }
            facade.sendNotification("CMD_LOAD_MAZE_BATTLE_ASSET",bparam);
         }
      }
      
      private function getP1(param1:UserVO) : UserVO
      {
         var _loc4_:UserVO = null;
         var _loc8_:Object = null;
         var _loc9_:int = 0;
         var _loc5_:String = null;
         var _loc3_:int = 0;
         var _loc2_:* = null;
         if(param1)
         {
            _loc8_ = DungeonRoleProxy.getJsonDataByRoleId(param1.charId);
            if(!_loc8_)
            {
               throw new NullError("DungeonRole 找不到=" + param1.charId);
            }
            _loc8_.charId = param1.charId;
            _loc8_.skill = {};
            _loc8_.keyboard = {};
            _loc9_ = 0;
            if(bparam.Config.bindUserKeyboard)
            {
               for each(var _loc7_:TakeSkillParam in param1.takeSkills)
               {
                  if(_loc7_.isSkill())
                  {
                     _loc8_.skill[_loc7_.skid] = _loc8_["skill1Lev"];
                     _loc8_.keyboard[_loc7_.acname] = _loc7_.skid;
                  }
               }
            }
            else
            {
               _loc9_ = 0;
               while(_loc9_ < ActionState.SKILL_NAMES.length)
               {
                  _loc5_ = ActionState.SKILL_NAMES[_loc9_];
                  if(_loc8_.hasOwnProperty(_loc5_))
                  {
                     _loc3_ = int(_loc8_[_loc5_]);
                     _loc8_.skill[_loc3_] = _loc8_[_loc5_ + "Lev"];
                     _loc8_.keyboard[_loc5_] = _loc3_;
                  }
                  _loc9_++;
               }
               _loc8_.keyboard[ActionState.SkillPassive] = _loc8_[ActionState.SkillPassive];
               _loc8_.keyboard["skillXp"] = _loc8_["skillXp"];
            }
            if(bparam.Config.canTakeItem)
            {
               for each(var _loc6_:TakeSkillParam in param1.takeSkills)
               {
                  if(_loc6_.isItem())
                  {
                     _loc8_.keyboard[_loc6_.acname] = _loc6_.itemId;
                  }
               }
               if(this.bparam.Config.autoTakeItemIds)
               {
                  _loc8_.keyboard["Item1"] = this.bparam.Config.autoTakeItemIds[0];
                  _loc8_.keyboard["Item2"] = this.bparam.Config.autoTakeItemIds[1];
               }
            }
            _loc4_ = UserModelManager.getIns().BuildUserVoByObject(_loc8_,param1.campId,param1.userId,param1.type,param1.ps,param1.name,true);
            _loc4_.isNotJoinBattle = param1.isNotJoinBattle;
         }
         return _loc4_;
      }
   }
}

