package xingdou.controls
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.buff.BuffConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.drops.DropParamBase;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.DropVO;
   import models.vo.UserVO;
   import models.vo.module.MazePropConfigVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.roles.Yy;
   import prefabs.scripts.roles.bls.Bl;
   import xingdou.MazeDungeonManager;
   import xingdou.MazePropVO;
   
   public class OnDamageXingDouCmd extends SimpleCommand
   {
      
      public function OnDamageXingDouCmd()
      {
         super();
         "CMD_ON_DAMAGE_XingDou";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc16_:MazePropVO = null;
         var _loc22_:int = 0;
         var _loc27_:MazePropVO = null;
         var _loc9_:Number = NaN;
         var _loc28_:Array = null;
         var _loc20_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:Array = null;
         var _loc32_:int = 0;
         var _loc17_:int = 0;
         var _loc10_:ManEntity = null;
         var _loc24_:Point = null;
         var _loc21_:int = 0;
         var _loc11_:Array = null;
         var _loc26_:DropVO = null;
         var _loc30_:DropParamBase = null;
         var _loc25_:UserVO = null;
         var _loc7_:Vector.<BuffConfigVO> = undefined;
         var _loc12_:GameObject = null;
         var _loc18_:ManEntity = null;
         var _loc23_:Number = NaN;
         var _loc19_:BuffConfigVO = null;
         var _loc8_:Bl = null;
         var _loc6_:Vector.<MazePropVO> = undefined;
         var _loc29_:int = 0;
         var _loc14_:MazePropVO = null;
         var _loc3_:Yy = null;
         _loc6_ = undefined;
         _loc29_ = 0;
         _loc14_ = null;
         super.execute(param1);
         var _loc5_:AttackInfoVO = param1.getBody().attinfo;
         var _loc15_:ManEntity = param1.getBody().att as ManEntity;
         var _loc13_:ManEntity = param1.getBody().hur as ManEntity;
         if(!_loc15_ || !_loc13_)
         {
            return;
         }
         var _loc31_:* = MazeDungeonManager.getIns().GetEquipSkills();
         _loc22_ = 0;
         while(_loc22_ < _loc31_.length)
         {
            _loc27_ = _loc31_[_loc22_];
            _loc9_ = BattleModelManager.getIns().getRandom("ondamagexingdou");
            if(_loc27_.config.param.hasOwnProperty("triggers"))
            {
               _loc28_ = _loc27_.config.param.triggers;
               _loc20_ = 0;
               for(; _loc20_ < _loc28_.length; _loc20_++)
               {
                  _loc4_ = _loc28_[_loc20_];
                  if(_loc4_.type == "lessthanHP" || _loc4_.type == "lessthanMP")
                  {
                     if(param1.getType() != "do1Second")
                     {
                        continue;
                     }
                  }
                  if(_loc4_.type == "currState")
                  {
                     if(param1.getType() != "do1Second")
                     {
                        continue;
                     }
                  }
                  if(_loc4_.type == "yyonDamgeBySkill5")
                  {
                     _loc16_ = _loc27_;
                  }
                  else
                  {
                     if(_loc4_.type == "toAttack")
                     {
                        if(param1.getType() != "toAttack")
                        {
                           continue;
                        }
                        if(_loc4_.actionState)
                        {
                           if(_loc15_.CurrentState != _loc4_.actionState)
                           {
                              continue;
                           }
                        }
                        else if(_loc4_.actionStates)
                        {
                           if(_loc4_.actionStates.indexOf(_loc15_.CurrentState) < 0)
                           {
                              continue;
                           }
                        }
                     }
                     if(_loc4_.type == "hideToAttack")
                     {
                        if(param1.getType() != _loc4_.type)
                        {
                           continue;
                        }
                        _loc2_ = _loc4_.releaseBuffs;
                        if(_loc2_)
                        {
                           _loc32_ = 0;
                           while(_loc32_ < _loc2_.length)
                           {
                              BuffManager.getIns().createBuffs(_loc2_[_loc32_],_loc15_,_loc15_);
                              _loc32_++;
                           }
                           continue;
                        }
                     }
                     if(_loc4_.type == "birth")
                     {
                        if(param1.getType() != _loc4_.type)
                        {
                           continue;
                        }
                        param1;
                     }
                     if(_loc4_.type == "summonBirth")
                     {
                        if(param1.getType() != _loc4_.type)
                        {
                           continue;
                        }
                     }
                     _loc17_ = 0;
                     if(_loc4_.hasOwnProperty("maxTriggerCount"))
                     {
                        _loc17_ = int(_loc4_.maxTriggerCount);
                     }
                     if(_loc4_.hasOwnProperty("triggerCount") == false)
                     {
                        _loc4_.triggerCount = 0;
                     }
                     if(!(_loc4_.triggerCount >= _loc17_ && _loc17_ > 0))
                     {
                        if(GameFrame.time - _loc4_.currCd >= _loc4_.cd)
                        {
                           if(_loc9_ < _loc4_["probability"])
                           {
                              _loc10_ = null;
                              if(_loc4_.type == "hurt")
                              {
                                 if(_loc5_ && _loc5_.hurtUser.type == "role" && _loc13_.summonSkill == null)
                                 {
                                    _loc10_ = _loc13_;
                                 }
                              }
                              else if(_loc4_.type == "att")
                              {
                                 if(_loc5_ && _loc5_.attUser.type == "role" && _loc15_.summonSkill == null)
                                 {
                                    _loc10_ = _loc15_;
                                 }
                              }
                              else if(_loc4_.type == "toAttack")
                              {
                                 _loc10_ = _loc15_;
                              }
                              else if(_loc4_.type == "birth")
                              {
                                 _loc10_ = _loc15_;
                                 if(_loc4_.con_job && _loc4_.con_job.length > 0)
                                 {
                                    if(_loc4_.con_job.indexOf(_loc10_.manConfig && _loc10_.manConfig.id) == -1)
                                    {
                                       _loc10_ = null;
                                    }
                                 }
                              }
                              else if(_loc4_.type == "summonBirth")
                              {
                                 if(_loc4_.summonMid == param1.getBody().summonMid)
                                 {
                                    _loc10_ = _loc15_;
                                 }
                              }
                              else if(_loc4_.type == "hurtDead")
                              {
                                 if(_loc5_ && _loc5_.attUser.type == "role")
                                 {
                                    if(_loc13_ && _loc5_.hurtUser && _loc5_.hurtUser.isDie)
                                    {
                                       _loc4_.summonCoord = new Rectangle(_loc13_.GetPosition().x,_loc13_.GetPosition().y,0,0);
                                       _loc4_.summonCoordType = 4;
                                       _loc10_ = _loc15_;
                                       if(_loc4_.hasOwnProperty("releaseDrops"))
                                       {
                                          _loc24_ = _loc13_.gameObject.localToGlobal(new Point());
                                          _loc21_ = 0;
                                          while(_loc21_ < _loc4_.releaseDrops.length)
                                          {
                                             _loc11_ = _loc4_.releaseDrops[_loc21_];
                                             _loc26_ = new DropVO();
                                             _loc26_.count = 1;
                                             _loc26_.type = "item";
                                             _loc26_.subType = _loc11_[int(_loc11_.length * Math.random())];
                                             _loc30_ = new DropParamBase(_loc26_,_loc13_.GetPosition().clone(),_loc24_,UserModelManager.getIns().playerUserVo1.userId);
                                             facade.sendNotification("cmdDropItem",_loc30_);
                                             _loc21_++;
                                          }
                                          continue;
                                       }
                                    }
                                 }
                              }
                              else if(_loc4_.type == "lessthanHP")
                              {
                                 if(_loc15_.userVo.hp / _loc15_.userVo.allhpMax <= _loc4_.lessthanHPRatio)
                                 {
                                    if(_loc15_.userVo.type == "role")
                                    {
                                       _loc10_ = _loc15_;
                                    }
                                 }
                              }
                              else if(_loc4_.type == "lessthanMP")
                              {
                                 if(_loc15_.userVo.mp / _loc15_.userVo.allmpMax <= _loc4_.lessthanMPRatio)
                                 {
                                    if(_loc15_.userVo.type == "role")
                                    {
                                       _loc10_ = _loc15_;
                                    }
                                 }
                              }
                              else if(_loc4_.type == "currState")
                              {
                                 if(_loc15_.userVo.type == "role")
                                 {
                                    _loc10_ = _loc15_;
                                 }
                              }
                              if(_loc10_)
                              {
                                 if(MazePropConfigVO(_loc27_.config).career > 0)
                                 {
                                    if(MazePropConfigVO(_loc27_.config).career != MazeDungeonManager.getIns().GetCareer(_loc10_.userVo.charId) && _loc10_.userVo.charId > -1)
                                    {
                                       _loc10_ = null;
                                    }
                                 }
                              }
                              if(_loc4_.type == "currState")
                              {
                                 if(_loc10_)
                                 {
                                    this.toCheckState(_loc4_,_loc15_);
                                 }
                                 _loc10_ = null;
                              }
                              if(_loc10_)
                              {
                                 this.todo(_loc10_,_loc27_,_loc4_);
                              }
                           }
                        }
                     }
                  }
               }
            }
            _loc22_++;
         }
         _loc31_.length = 0;
         _loc31_ = null;
         if(param1.getType() && param1.getType() == "do1Second")
         {
            _loc25_ = _loc15_.userVo as UserVO;
            if(!_loc25_)
            {
            }
            _loc7_ = MazeDungeonManager.getIns().GetBattleBuffs(_loc25_.charId,"run",-1);
            _loc12_ = _loc15_.gameObject;
            if(_loc12_)
            {
               _loc18_ = _loc15_;
               _loc22_ = 0;
               _loc22_ = 0;
               while(_loc22_ < _loc7_.length)
               {
                  _loc23_ = _loc7_[_loc22_].id;
                  if(_loc18_.CurrentState == "runNormal")
                  {
                     if(BuffManager.getIns().getEntityBuffByBuffConfigId(_loc18_,_loc23_) == null)
                     {
                        BuffManager.getIns().createBuffs(_loc23_,_loc18_,_loc18_);
                     }
                  }
                  else
                  {
                     BuffManager.getIns().removeEntityBuffByBuffId(_loc18_,[_loc23_]);
                  }
                  _loc19_ = BuffManager.getIns().getBuffConfigById(_loc23_);
                  _loc22_++;
               }
            }
            if(_loc15_ is Bl)
            {
               _loc8_ = _loc15_ as Bl;
               _loc6_ = MazeDungeonManager.getIns().GetShenQis();
               _loc29_ = 0;
               while(_loc29_ < _loc6_.length)
               {
                  _loc14_ = _loc6_[_loc29_];
                  if(!isNaN(_loc14_.swordTimeScale))
                  {
                     _loc8_.To_SwordTimeScale(_loc14_.swordTimeScale);
                  }
                  if(!isNaN(_loc14_.powerMaxScale))
                  {
                     _loc8_.To_PowerMaxScale(_loc14_.powerMaxScale);
                  }
                  _loc29_++;
               }
            }
            if(_loc15_ is Yy)
            {
               _loc3_ = _loc15_ as Yy;
               _loc6_ = MazeDungeonManager.getIns().GetShenQis();
               _loc29_ = 0;
               while(_loc29_ < _loc6_.length)
               {
                  _loc14_ = _loc6_[_loc29_];
                  if(!isNaN(_loc14_.addPowerScale))
                  {
                     _loc3_.To_PowerScale(_loc14_.addPowerScale);
                  }
                  if(!isNaN(_loc14_.yySkill246Total))
                  {
                     _loc3_.To_YySkill246Total(_loc14_.yySkill246Total);
                  }
                  if(_loc14_.yySkill8 > 0)
                  {
                     _loc3_.To_YySkill8(_loc14_.yySkill8);
                  }
                  _loc29_++;
               }
               if(_loc16_)
               {
                  _loc3_.yyonDamgeBySkill5Prop(_loc16_);
               }
            }
         }
      }
      
      private function toCheckState(param1:Object, param2:ManEntity) : void
      {
         var _loc5_:Vector.<BuffConfigVO> = undefined;
         var _loc6_:BuffConfigVO = null;
         var _loc4_:GameObject = null;
         var _loc8_:ManEntity = null;
         var _loc10_:int = 0;
         var _loc3_:Number = NaN;
         var _loc9_:BuffConfigVO = null;
         if(param1.hasOwnProperty("releaseBuffs"))
         {
            _loc5_ = new Vector.<BuffConfigVO>();
            for each(var _loc7_:Number in param1.releaseBuffs)
            {
               _loc6_ = BuffManager.getIns().getBuffConfigById(_loc7_);
               _loc5_.push(_loc6_);
            }
            _loc4_ = param2.gameObject;
            if(_loc4_)
            {
               _loc8_ = param2;
               _loc10_ = 0;
               _loc10_ = 0;
               while(_loc10_ < _loc5_.length)
               {
                  _loc3_ = _loc5_[_loc10_].id;
                  if(param1.values.indexOf(_loc8_.CurrentState) > -1)
                  {
                     if(BuffManager.getIns().getEntityBuffByBuffConfigId(_loc8_,_loc3_) == null)
                     {
                        BuffManager.getIns().createBuffs(_loc3_,_loc8_,_loc8_);
                     }
                  }
                  else
                  {
                     BuffManager.getIns().removeEntityBuffByBuffId(_loc8_,[_loc3_]);
                  }
                  _loc9_ = BuffManager.getIns().getBuffConfigById(_loc3_);
                  _loc10_++;
               }
            }
         }
      }
      
      private function toReleaseBuffs(param1:Object, param2:ManEntity) : void
      {
         var _loc5_:Vector.<BuffConfigVO> = undefined;
         var _loc6_:BuffConfigVO = null;
         var _loc4_:GameObject = null;
         var _loc8_:ManEntity = null;
         var _loc9_:int = 0;
         var _loc3_:Number = NaN;
         if(param1.hasOwnProperty("releaseBuffs"))
         {
            _loc5_ = new Vector.<BuffConfigVO>();
            for each(var _loc7_:Number in param1.releaseBuffs)
            {
               _loc6_ = BuffManager.getIns().getBuffConfigById(_loc7_);
               _loc5_.push(_loc6_);
            }
            _loc4_ = param2.gameObject;
            if(_loc4_)
            {
               _loc8_ = param2;
               _loc9_ = 0;
               _loc9_ = 0;
               while(_loc9_ < _loc5_.length)
               {
                  _loc3_ = _loc5_[_loc9_].id;
                  BuffManager.getIns().createBuffs(_loc3_,_loc8_,_loc8_);
                  _loc9_++;
               }
            }
         }
      }
      
      private function todo(param1:ManEntity, param2:Object, param3:Object) : void
      {
         var _loc6_:String = null;
         var _loc5_:int = 0;
         var _loc7_:Vector.<CharEntity> = undefined;
         var _loc8_:Array = param3.releaseAc;
         if(_loc8_ && _loc8_.length > 0)
         {
            _loc5_ = _loc8_.length * Math.random();
            _loc6_ = _loc8_[_loc5_];
         }
         var _loc4_:Boolean = true;
         if(param3.hasOwnProperty("midRelease"))
         {
            _loc4_ = false;
            _loc7_ = GameFrame.battleModelManager.getEntitysByCharId(param3.midRelease[0]);
            if(_loc7_ && _loc7_.length > 0)
            {
               param1 = _loc7_[0];
               param1.ToAttack(param3.midRelease[1]);
            }
         }
         if(_loc4_)
         {
            if(param3.hasOwnProperty("releaseBuffs"))
            {
               this.toReleaseBuffs(param3,param1);
            }
            else
            {
               if(param3.summonMonster == 111)
               {
               }
               param1.ReleasePropSkill(param3.summonMonster,_loc6_,0,param3.summonExistCount,param3.summonDeadWay == 1,param3.summonSurvivalTime || NaN,param3);
            }
         }
         param3.currCd = GameFrame.time;
         param3.triggerCount++;
      }
   }
}

