package controllers.battle
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.ManCreateManager;
   import com.wdcgame.engine.model.MonsterBirthVO;
   import com.wdcgame.engine.model.ReviveParam;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.drops.DropParamBase;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.geom.Point;
   import models.constants.BattleConst;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import models.managers.DropModelManager;
   import models.managers.PetBrawlManager;
   import models.managers.TowerModelManager;
   import models.managers.UserModelManager;
   import models.vo.BattleLevelParam;
   import models.vo.DropVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class EntityDeadCmd extends SimpleCommand
   {
      
      public static var DeadPoint:Point;
      
      public function EntityDeadCmd()
      {
         super();
         "cmdEntityDead";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc8_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc24_:ReviveParam = null;
         var _loc23_:Boolean = false;
         var _loc2_:Boolean = false;
         var _loc11_:Vector.<UserVOBase> = undefined;
         var _loc10_:int = 0;
         _loc23_ = false;
         _loc2_ = false;
         var _loc15_:BattleLevelParam = null;
         var _loc21_:Array = null;
         _loc11_ = undefined;
         _loc10_ = 0;
         _loc8_ = false;
         var _loc18_:Boolean = false;
         var _loc19_:Boolean = false;
         var _loc17_:Vector.<DropVO> = undefined;
         var _loc13_:int = 0;
         var _loc20_:DropParamBase = null;
         _loc17_ = undefined;
         var _loc3_:Array = null;
         _loc13_ = 0;
         _loc20_ = null;
         var _loc9_:MonsterBirthVO = null;
         var _loc14_:Array = null;
         var _loc22_:GameObject = null;
         var _loc12_:GameObject = param1.getBody().ga;
         var _loc5_:UserVOBase = param1.getBody().userVo;
         _loc5_.x = _loc12_.Position.x;
         _loc5_.y = _loc12_.Position.y;
         try
         {
            if(_loc5_.configVo.boss == 1 && GameFrame.battleModelManager.levelInfo.Config.islh())
            {
               if(_loc12_ && _loc12_.tag == "monster")
               {
                  _loc8_ = true;
                  if(_loc12_.parentGameObject || _loc12_.includeScreen == false || _loc5_.charId == 9001)
                  {
                     _loc8_ = false;
                  }
                  BattleModelManager.getIns().addCurrentMonsterTotalNum(_loc5_.charId,-1,_loc8_);
               }
               return;
            }
         }
         catch(error:Error)
         {
         }
         var _loc16_:Point = _loc12_.localToGlobal(new Point());
         var _loc4_:Boolean = false;
         var _loc6_:Boolean = false;
         if(_loc12_.tag == "player")
         {
            _loc7_ = GameFrame.battleModelManager.getMeAllRoleDead();
            SimpleTextLog.getIns().log2("所有角色死亡=" + _loc7_);
            if(GameFrame.battleModelManager.levelInfo.isXingDou)
            {
               _loc24_ = new ReviveParam(_loc5_.ps == 1,_loc5_.ps == 2,false,-1,-1,-1,-1,false);
               _loc24_.SetReviveP(_loc5_.ps);
               facade.sendNotification("CMD_REVIVE_MAZE_PLAYER",_loc24_);
            }
            if(GameFrame.battleModelManager.levelInfo.Config.countdownMode == 3)
            {
               if(_loc5_.isMe == false)
               {
                  ApplicationFacade.getInstance().sendNotification("cmdStageClear",null,"otherD");
                  return;
               }
            }
            if(_loc7_ && GameFrame.battleModelManager.levelInfo.isOver == false && GameFrame.battleModelManager.levelInfo.isMultiplayer == false)
            {
               GameFrame.battleModelManager.levelInfo.isOver = true;
               Debug.Log("levelInfo.Config.resurrection=" + GameFrame.battleModelManager.levelInfo.Config.resurrection);
               if(GameFrame.battleModelManager.levelInfo.isMultiplayer == false)
               {
                  if(GameFrame.battleModelManager.levelInfo.isUnionBoss)
                  {
                     facade.sendNotification("CMD_CONTINUE_GAME_UNION_BOSS");
                  }
                  else if(GameFrame.battleModelManager.levelInfo.isWorldBoss)
                  {
                     facade.sendNotification("CMD_CONTINUE_GAME_UNION_BOSS");
                  }
                  else if(GameFrame.battleModelManager.levelInfo.isXingDou == false)
                  {
                     if(GameFrame.battleModelManager.levelInfo.Config.isHalo() == false)
                     {
                        CommandModelManager.pause();
                     }
                     if(GameFrame.battleModelManager.levelInfo.Config.resurrection != 0)
                     {
                        facade.sendNotification("CMD_CONTINUE_GAME",_loc5_);
                     }
                     else if(!GameFrame.battleModelManager.levelInfo.Config.isHalo())
                     {
                        CommandModelManager.missionCompleteFail("entitydeadcmd");
                     }
                  }
               }
               else if(_loc5_.isMe)
               {
                  facade.sendNotification("CMD_CONTINUE_GAME",_loc5_);
               }
            }
            else if(!(GameFrame.battleModelManager.levelInfo.Config.isPvP2() || GameFrame.battleModelManager.levelInfo.Config.isQc2()))
            {
               if(GameFrame.battleModelManager.levelInfo.isMultiplayer && _loc5_.isMe)
               {
                  if(!GameFrame.battleModelManager.levelInfo.Config.isHalo())
                  {
                     facade.sendNotification("CMD_CONTINUE_GAME",_loc5_);
                  }
               }
            }
            return;
         }
         if(_loc5_.type == "horse")
         {
            if(GameFrame.battleModelManager.levelInfo.Config.isHetiBattle())
            {
               if(GameFrame.battleModelManager.levelInfo.isOver == false)
               {
                  GameFrame.battleModelManager.levelInfo.isOver = true;
                  CommandModelManager.missionCompleteFail("entitydeadcmd");
               }
            }
            return;
         }
         if(_loc5_.type == "pet")
         {
            if(GameFrame.battleModelManager.levelInfo.Config.isPetPk() || GameFrame.battleModelManager.levelInfo.Config.isPetTower() || GameFrame.battleModelManager.levelInfo.Config.isPetLeiTai())
            {
               if(GameFrame.battleModelManager.levelInfo.isOver == false)
               {
                  _loc23_ = true;
                  _loc2_ = true;
                  _loc11_ = GameFrame.battleModelManager.levelInfo.users;
                  _loc10_ = 0;
                  while(_loc10_ < _loc11_.length)
                  {
                     if(!(!_loc11_[_loc10_] || _loc11_[_loc10_].isNotJoinBattle))
                     {
                        if(_loc11_[_loc10_].isDie == false)
                        {
                           if(_loc11_[_loc10_].campId == 1)
                           {
                              _loc23_ = false;
                           }
                           else if(_loc11_[_loc10_].campId == 2)
                           {
                              _loc2_ = false;
                           }
                        }
                     }
                     _loc10_++;
                  }
                  if(_loc23_)
                  {
                     GameFrame.battleModelManager.levelInfo.isOver = true;
                     if(!GameFrame.battleModelManager.levelInfo.test1000)
                     {
                        CommandModelManager.missionCompleteFail("entitydeadcmd");
                     }
                     else
                     {
                        ApplicationFacade.getInstance().sendNotification("NF_RE_PLAY",0);
                     }
                  }
                  else if(_loc2_)
                  {
                     GameFrame.battleModelManager.levelInfo.isOver = true;
                     if(!GameFrame.battleModelManager.levelInfo.test1000)
                     {
                        ApplicationFacade.getInstance().sendNotification("cmdStageClear",null);
                     }
                     else
                     {
                        ApplicationFacade.getInstance().sendNotification("NF_RE_PLAY",1);
                     }
                  }
               }
            }
            if(GameFrame.battleModelManager.levelInfo.Config.isPetBrawl())
            {
               if(GameFrame.battleModelManager.levelInfo.isOver == false)
               {
                  _loc23_ = true;
                  _loc2_ = true;
                  _loc15_ = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
                  _loc21_ = [];
                  _loc11_ = GameFrame.battleModelManager.levelInfo.users;
                  _loc10_ = 0;
                  while(_loc10_ < _loc11_.length)
                  {
                     if(!(!_loc11_[_loc10_] || _loc11_[_loc10_].isNotJoinBattle))
                     {
                        _loc21_[_loc10_] = _loc11_[_loc10_].hp / _loc11_[_loc10_].allhpMax;
                        if(_loc11_[_loc10_].isDie == false)
                        {
                           if(_loc15_.isPetBrawlSee)
                           {
                              if(_loc11_[_loc10_].rid == _loc15_.otherData.playerList[0])
                              {
                                 _loc23_ = false;
                              }
                              else
                              {
                                 _loc2_ = false;
                              }
                           }
                           else if(_loc11_[_loc10_].isPetBrawlMe)
                           {
                              _loc23_ = false;
                           }
                           else
                           {
                              _loc2_ = false;
                           }
                        }
                     }
                     _loc10_++;
                  }
                  if(_loc23_ && _loc2_)
                  {
                     PetBrawlManager.getIns().fightEnd(0,_loc21_);
                     GameFrame.battleModelManager.levelInfo.isOver = true;
                  }
                  else if(_loc23_)
                  {
                     PetBrawlManager.getIns().fightEnd(2,_loc21_);
                     GameFrame.battleModelManager.levelInfo.isOver = true;
                  }
                  else if(_loc2_)
                  {
                     PetBrawlManager.getIns().fightEnd(1,_loc21_);
                     GameFrame.battleModelManager.levelInfo.isOver = true;
                  }
               }
            }
         }
         else
         {
            if(_loc5_.type == "npc")
            {
               if(!_loc12_.objectVo)
               {
               }
               if(BattleModelManager.getIns().getAllNpcDead())
               {
                  CommandModelManager.missionCompleteFail("NPC死亡");
               }
               return;
            }
            if(_loc12_.tag == "monster")
            {
               if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isOut)
               {
                  return;
               }
               _loc8_ = true;
               if(_loc12_.parentGameObject || _loc12_.includeScreen == false || _loc5_.charId == 9001 || GameFrame.battleModelManager.levelInfo.Config.isFu() || GameFrame.battleModelManager.levelInfo.Config.isLu() || GameFrame.battleModelManager.levelInfo.Config.isShou())
               {
                  _loc8_ = false;
               }
               BattleModelManager.getIns().addCurrentMonsterTotalNum(_loc5_.charId,-1,_loc8_);
               facade.sendNotification(BattleConst.NF_ADD_MONSTER);
               ManCreateManager.getIns().onMonsterDie(_loc12_);
               _loc19_ = false;
               if(_loc19_ == false && _loc5_.campId != 1)
               {
                  _loc17_ = BattleModelManager.getIns().getDrop(_loc5_.charId);
                  if(_loc17_ && _loc17_.length > 0)
                  {
                     _loc13_ = 0;
                     while(_loc13_ < _loc17_.length)
                     {
                        _loc20_ = new DropParamBase(_loc17_[_loc13_],_loc12_.Position.clone(),_loc16_,UserModelManager.getIns().playerUserVo1.userId);
                        facade.sendNotification("cmdDropItem",_loc20_);
                        _loc13_++;
                     }
                     _loc17_ = null;
                  }
                  if(GameFrame.battleModelManager.levelInfo)
                  {
                     if(GameFrame.battleModelManager.levelInfo.Config.countdownMode > 0)
                     {
                        if(_loc5_.charId == 8998)
                        {
                           TowerModelManager.getIns().onBoxDead(_loc5_.charId,_loc12_.Position.clone(),_loc16_);
                        }
                     }
                     else if(GameFrame.battleModelManager.levelInfo.Config.isNewSkyTree())
                     {
                        if(_loc5_.charId == 8998)
                        {
                           DropModelManager.getIns().toDrop(GameFrame.battleModelManager.levelInfo.drops,_loc5_.charId,_loc12_.Position.clone(),_loc16_);
                        }
                     }
                  }
               }
               else
               {
                  _loc17_ = BattleModelManager.getIns().getDrop(_loc5_.charId);
                  if(_loc17_ && _loc17_.length > 0)
                  {
                     _loc3_ = [];
                     _loc13_ = 0;
                     while(_loc13_ < _loc17_.length)
                     {
                        _loc20_ = new DropParamBase(_loc17_[_loc13_],_loc12_.Position.clone(),_loc16_,UserModelManager.getIns().playerUserVo1.userId);
                        _loc3_.push(_loc20_);
                        facade.sendNotification("cmdDropItem",_loc20_);
                        _loc13_++;
                     }
                  }
               }
               _loc18_ = BattleModelManager.getIns().getAllMonsterDead();
               SimpleTextLog.getIns().log2("isAllMonsterDie=" + _loc18_);
               if(_loc18_)
               {
               }
               _loc9_ = _loc12_.monsterBirthVo;
               if(_loc9_ && _loc9_.properties.hasOwnProperty("onDeadToActiveOtherObjs"))
               {
                  _loc14_ = _loc9_.properties.onDeadToActiveOtherObjs.split(";");
                  _loc13_ = 0;
                  while(_loc13_ < _loc14_.length)
                  {
                     _loc22_ = GameObject.FindGameObjectByName(_loc14_[_loc13_]);
                     if(_loc22_)
                     {
                        _loc22_.active = true;
                     }
                     _loc13_++;
                  }
                  delete _loc9_.properties.onDeadToActiveOtherObjs;
               }
               if(_loc9_ && _loc9_.properties.hasOwnProperty("StageClearCmd"))
               {
                  if(_loc9_.properties.StageClearCmd)
                  {
                     ApplicationFacade.getInstance().sendNotification("cmdStageClear",null);
                  }
               }
            }
         }
      }
   }
}

