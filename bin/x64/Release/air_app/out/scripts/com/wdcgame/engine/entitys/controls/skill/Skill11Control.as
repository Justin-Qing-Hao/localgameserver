package com.wdcgame.engine.entitys.controls.skill
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.TargetPosition;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import prefabs.controls.ManFrameControl;
   import prefabs.scripts.ManEntity;
   
   public class Skill11Control extends SkillControl
   {
      
      private var fixScaleX:int = 0;
      
      public function Skill11Control(param1:CharEntity, param2:String, param3:SkillParam, param4:ManResourceVO, param5:Vector2D, param6:Vector2D, param7:int)
      {
         super(param1,param2,param3,param4,param5,param6,param7);
      }
      
      override public function Awake() : void
      {
         var _loc16_:int = 0;
         var _loc2_:Vector.<GameObject> = undefined;
         var _loc27_:GameObject = null;
         var _loc4_:Vector2D = null;
         var _loc6_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc12_:UserVOBase = null;
         var _loc25_:Point = null;
         var _loc23_:Rectangle = null;
         var _loc5_:Vector2D = null;
         var _loc1_:ManEntity = null;
         _loc5_ = null;
         _loc1_ = null;
         _loc5_ = null;
         _loc1_ = null;
         var _loc11_:int = 0;
         _loc11_ = 0;
         var _loc18_:int = 0;
         var _loc10_:int = 0;
         var _loc7_:int = 0;
         _loc18_ = 0;
         var _loc3_:GameObject = null;
         _loc10_ = 0;
         _loc7_ = 0;
         _loc18_ = 0;
         _loc3_ = null;
         _loc10_ = 0;
         _loc7_ = 0;
         _loc25_ = null;
         _loc23_ = null;
         _loc18_ = 0;
         var _loc22_:Rectangle = null;
         var _loc19_:Array = null;
         var _loc17_:int = 0;
         _loc10_ = 0;
         _loc7_ = 0;
         var _loc26_:Vector2D = null;
         var _loc20_:int = 0;
         var _loc9_:ManFrameControl = null;
         var _loc21_:Boolean = false;
         var _loc24_:Boolean = false;
         var _loc8_:int = 0;
         var _loc15_:CharEntity = null;
         super.Awake();
         11;
         var _loc14_:GameObject = this._parent.gameObject;
         if(_loc14_)
         {
            _loc16_ = 0;
            _loc4_ = _loc14_.Position.clone();
            _loc6_ = _loc4_.x;
            _loc13_ = _loc4_.y;
            if(skill.summonCoordType == 1)
            {
               _loc6_ += skill.summonCoord.x * _loc14_.DirectionX;
               _loc13_ += skill.summonCoord.y;
            }
            else if(skill.summonCoordType == 2)
            {
               _loc6_ = skill.summonCoord.x + _loc14_.screenRangeConfigVo.x;
               _loc13_ = skill.summonCoord.y + _loc14_.screenRangeConfigVo.y;
            }
            else if(skill.summonCoordType == 3)
            {
               _loc6_ = skill.summonCoord.x + skill.summonCoord.width * GameFrame.battleModelManager.getRandom("Skill11Control1") + _loc14_.screenRangeConfigVo.x;
               _loc13_ = skill.summonCoord.y + skill.summonCoord.height * GameFrame.battleModelManager.getRandom("Skill11Control2") + _loc14_.screenRangeConfigVo.y;
            }
            else if(skill.summonCoordType == 4)
            {
               _loc6_ = skill.summonCoord.x;
               _loc13_ = skill.summonCoord.y;
            }
            else if(skill.summonCoordType == 8)
            {
               _loc6_ = skill.summonCoord.x + _loc14_.screenRangeConfigVo.x;
               _loc13_ = skill.summonCoord.y + _loc14_.screenRangeConfigVo.y;
            }
            else if(skill.summonCoordType == 5)
            {
               _loc2_ = GameFrame.battleModelManager.getManNoMeCampHatred(_loc14_);
               _loc16_ = 0;
               if(_loc16_ < _loc2_.length)
               {
                  _loc27_ = _loc2_[_loc16_];
               }
               if(_loc27_)
               {
                  _loc6_ = _loc27_.Position.x;
                  _loc13_ = _loc27_.Position.y;
               }
            }
            else if(skill.summonCoordType == 16)
            {
               _loc2_ = GameFrame.battleModelManager.getManNoMeCamp(_loc14_.campId,this._parent.hasNoHideEffect());
               _loc16_ = 0;
               while(_loc16_ < _loc2_.length)
               {
                  _loc27_ = _loc2_[_loc16_];
                  if(_loc27_)
                  {
                     _loc25_ = new Point();
                     _loc25_ = _loc27_.localToGlobal(_loc25_);
                     _loc23_ = new Rectangle(0,0,940,600);
                     if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer)
                     {
                        break;
                     }
                     if(_loc23_.containsPoint(_loc25_))
                     {
                        break;
                     }
                     _loc27_ = null;
                  }
                  _loc16_++;
               }
               if(_loc27_)
               {
                  _loc6_ = _loc27_.Position.x;
                  _loc13_ = _loc27_.Position.y;
               }
            }
            else if(skill.summonCoordType == 15)
            {
               _loc27_ = GameFrame.battleModelManager.getManInNearView(_loc14_.Position,_loc14_.campId,false,this._parent.hasNoHideEffect());
               if(_loc27_)
               {
                  _loc6_ = _loc27_.Position.x;
                  _loc13_ = _loc27_.Position.y;
                  _loc5_ = _loc27_.Position.clone();
                  _loc5_.y = _loc5_.y - 60;
                  _loc1_ = _loc27_.getComponent(ManEntity) as ManEntity;
                  if(_loc1_)
                  {
                     if(_loc1_.userVo && _loc1_.userVo.configVo && _loc1_.userVo.configVo.bodyRec)
                     {
                        _loc5_.x += (_loc1_.userVo.configVo.bodyRec.x + _loc1_.userVo.configVo.bodyRec.width / 2) * _loc27_.DirectionX;
                        _loc5_.y += 60;
                        _loc5_.y += _loc1_.userVo.configVo.bodyRec.y;
                        _loc5_.y += _loc1_.userVo.configVo.bodyRec.height / 2;
                     }
                  }
                  _loc6_ = _loc5_.x;
                  _loc13_ = _loc5_.y;
               }
               if(_loc6_ <= 100)
               {
                  _loc6_ = 100;
               }
               if(_loc13_ <= 100)
               {
                  _loc13_ = 100;
               }
            }
            else if(skill.summonCoordType == 6)
            {
               _loc27_ = GameFrame.battleModelManager.getManInFrontNearNoMeCamp(_loc14_.DirectionX,_loc14_.campId,_loc14_.Position.x,this._parent.hasNoHideEffect());
               if(_loc27_)
               {
                  _loc6_ = _loc27_.Position.x;
                  _loc13_ = _loc27_.Position.y;
                  _loc5_ = _loc27_.Position.clone();
                  _loc5_.y = _loc5_.y - 60;
                  _loc1_ = _loc27_.getComponent(ManEntity) as ManEntity;
                  if(_loc1_)
                  {
                     if(_loc1_.userVo && _loc1_.userVo.configVo && _loc1_.userVo.configVo.bodyRec)
                     {
                        _loc5_.x += (_loc1_.userVo.configVo.bodyRec.x + _loc1_.userVo.configVo.bodyRec.width / 2) * _loc27_.DirectionX;
                        _loc5_.y += 60;
                        _loc5_.y += _loc1_.userVo.configVo.bodyRec.y;
                        _loc5_.y += _loc1_.userVo.configVo.bodyRec.height / 2;
                     }
                  }
                  _loc6_ = _loc5_.x;
                  _loc13_ = _loc5_.y;
               }
            }
            else if(skill.summonCoordType == 65)
            {
               _loc27_ = GameFrame.battleModelManager.getManInFrontNearNoMeCamp(_loc14_.DirectionX,_loc14_.campId,_loc14_.Position.x,this._parent.hasNoHideEffect());
               if(!_loc27_)
               {
                  _loc27_ = GameFrame.battleModelManager.getManInBackNearNoMeCamp(_loc14_.DirectionX,_loc14_.campId,_loc14_.Position.x,this._parent.hasNoHideEffect());
               }
               if(_loc27_)
               {
                  _loc6_ = _loc27_.Position.x;
                  _loc13_ = _loc27_.Position.y;
                  _loc5_ = _loc27_.Position.clone();
                  _loc5_.y = _loc5_.y - 60;
                  _loc1_ = _loc27_.getComponent(ManEntity) as ManEntity;
                  if(_loc1_)
                  {
                     if(_loc1_.userVo && _loc1_.userVo.configVo && _loc1_.userVo.configVo.bodyRec)
                     {
                        _loc5_.x += (_loc1_.userVo.configVo.bodyRec.x + _loc1_.userVo.configVo.bodyRec.width / 2) * _loc27_.DirectionX;
                        _loc5_.y += 60;
                        _loc5_.y += _loc1_.userVo.configVo.bodyRec.y;
                        _loc5_.y += _loc1_.userVo.configVo.bodyRec.height / 2;
                     }
                  }
                  _loc6_ = _loc5_.x;
                  _loc13_ = _loc5_.y;
               }
            }
            else if(skill.summonCoordType == 9)
            {
               _loc2_ = GameFrame.battleModelManager.getManNoMeCamp(_loc14_.campId,this._parent.hasNoHideEffect());
               _loc11_ = 0;
               _loc11_ = BattleModelManager.getIns().getRandom("selectenemyposfixedy") * _loc2_.length;
               _loc16_ = 0;
               while(_loc16_ < _loc2_.length)
               {
                  if(_loc16_ == _loc11_)
                  {
                     _loc27_ = _loc2_[_loc16_];
                     break;
                  }
                  _loc16_++;
               }
               if(_loc27_)
               {
                  _loc6_ = _loc27_.Position.x;
                  _loc13_ = skill.summonCoord.y;
               }
               if(_loc14_ && _loc14_.screenRangeConfigVo)
               {
                  if(_loc6_ <= _loc14_.screenRangeConfigVo.x + 100)
                  {
                     _loc6_ = _loc14_.screenRangeConfigVo.x + 100;
                  }
                  else if(_loc6_ >= _loc14_.screenRangeConfigVo.x + _loc14_.screenRangeConfigVo.width - 100)
                  {
                     _loc6_ = _loc14_.screenRangeConfigVo.x + _loc14_.screenRangeConfigVo.width - 100;
                  }
                  if(_loc13_ <= _loc14_.screenRangeConfigVo.y + 100)
                  {
                     _loc13_ = _loc14_.screenRangeConfigVo.y + 100;
                  }
                  else if(_loc13_ >= _loc14_.screenRangeConfigVo.y + _loc14_.screenRangeConfigVo.height - 100)
                  {
                     _loc13_ = _loc14_.screenRangeConfigVo.y + _loc14_.screenRangeConfigVo.height - 100;
                  }
               }
            }
            else if(skill.summonCoordType == 91)
            {
               _loc2_ = GameFrame.battleModelManager.getManNoMeCamp(_loc14_.campId,this._parent.hasNoHideEffect());
               _loc11_ = 0;
               _loc16_ = 0;
               while(_loc16_ < _loc2_.length)
               {
                  if(_loc16_ == _loc11_)
                  {
                     _loc27_ = _loc2_[_loc16_];
                     break;
                  }
                  _loc16_++;
               }
               if(_loc27_)
               {
                  _loc6_ = _loc27_.Position.x;
                  _loc13_ = skill.summonCoord.y;
               }
               if(_loc14_ && _loc14_.screenRangeConfigVo)
               {
                  if(_loc6_ <= _loc14_.screenRangeConfigVo.x + 100)
                  {
                     _loc6_ = _loc14_.screenRangeConfigVo.x + 100;
                  }
                  else if(_loc6_ >= _loc14_.screenRangeConfigVo.x + _loc14_.screenRangeConfigVo.width - 100)
                  {
                     _loc6_ = _loc14_.screenRangeConfigVo.x + _loc14_.screenRangeConfigVo.width - 100;
                  }
                  if(_loc13_ <= _loc14_.screenRangeConfigVo.y + 100)
                  {
                     _loc13_ = _loc14_.screenRangeConfigVo.y + 100;
                  }
                  else if(_loc13_ >= _loc14_.screenRangeConfigVo.y + _loc14_.screenRangeConfigVo.height - 100)
                  {
                     _loc13_ = _loc14_.screenRangeConfigVo.y + _loc14_.screenRangeConfigVo.height - 100;
                  }
               }
            }
            else if(skill.summonCoordType == 7)
            {
               _loc27_ = GameFrame.battleModelManager.getManInFrontFarNoMeCamp(_loc14_.DirectionX,_loc14_.campId,_loc14_.Position.x,this._parent.hasNoHideEffect());
               if(_loc27_)
               {
                  _loc6_ = _loc27_.Position.x;
                  _loc13_ = _loc27_.Position.y;
               }
            }
            else if(skill.summonCoordType == 10 || skill.summonCoordType == 101 || skill.summonCoordType == 17)
            {
               if(GameFrame.battleModelManager.levelInfo)
               {
                  _loc18_ = 0;
                  while(_loc18_ < GameFrame.battleModelManager.levelInfo.users.length)
                  {
                     _loc12_ = GameFrame.battleModelManager.levelInfo.users[_loc18_];
                     if(_loc12_ && _loc12_.isDie == false && _loc12_.isNotJoinBattle == false)
                     {
                        _loc27_ = GameFrame.battleModelManager.getEntityByUserVo(_loc12_);
                        break;
                     }
                     _loc18_++;
                  }
               }
               if(!_loc27_)
               {
                  _loc27_ = UserModelManager.getIns().getPlayerHorses();
               }
               if(_loc27_)
               {
                  _loc10_ = 0;
                  _loc7_ = 0;
                  if(skill.summonCoord)
                  {
                     _loc10_ = skill.summonCoord.x;
                     _loc7_ = skill.summonCoord.y;
                  }
                  _loc6_ = _loc27_.Position.x + _loc10_ * _loc14_.DirectionX;
                  if(this.skill.useTargetOffset)
                  {
                     _loc6_ = _loc27_.Position.x + _loc10_ * _loc27_.DirectionX;
                  }
                  _loc13_ = _loc27_.Position.y + _loc7_;
                  if(skill.summonCoordType == 17)
                  {
                     _loc13_ = _loc7_;
                  }
               }
               if(_loc14_ && _loc14_.screenRangeConfigVo)
               {
                  if(_loc6_ <= _loc14_.screenRangeConfigVo.x + 100)
                  {
                     _loc6_ = _loc14_.screenRangeConfigVo.x + 100;
                  }
                  else if(_loc6_ >= _loc14_.screenRangeConfigVo.x + _loc14_.screenRangeConfigVo.width - 100)
                  {
                     _loc6_ = _loc14_.screenRangeConfigVo.x + _loc14_.screenRangeConfigVo.width - 100;
                  }
                  if(_loc13_ <= _loc14_.screenRangeConfigVo.y + 100)
                  {
                     _loc13_ = _loc14_.screenRangeConfigVo.y + 100;
                  }
                  else if(_loc13_ >= _loc14_.screenRangeConfigVo.y + _loc14_.screenRangeConfigVo.height - 100)
                  {
                     _loc13_ = _loc14_.screenRangeConfigVo.y + _loc14_.screenRangeConfigVo.height - 100;
                  }
               }
            }
            else if(skill.summonCoordType == 11)
            {
               _loc2_ = GameObject.FindGameObjectsWithTag("player");
               _loc18_ = 0;
               while(_loc18_ < _loc2_.length)
               {
                  _loc3_ = _loc2_[_loc18_];
                  if(_loc3_ && _loc14_ && _loc14_.parentGameObject == _loc3_)
                  {
                     _loc27_ = _loc3_;
                     break;
                  }
                  _loc18_++;
               }
               if(_loc27_)
               {
                  _loc10_ = 0;
                  _loc7_ = 0;
                  if(skill.summonCoord)
                  {
                     _loc10_ = skill.summonCoord.x;
                     _loc7_ = skill.summonCoord.y;
                  }
                  _loc6_ = _loc27_.Position.x + _loc10_ * _loc14_.DirectionX;
                  if(this.skill.useTargetOffset)
                  {
                     _loc6_ = _loc27_.Position.x + _loc10_ * _loc27_.DirectionX;
                  }
                  _loc13_ = _loc27_.Position.y + _loc7_;
               }
            }
            else if(skill.summonCoordType == 32)
            {
               _loc2_ = GameObject.FindGameObjectsWithTag("player");
               if(_loc14_.parentGameObject && _loc14_.parentGameObject.tags.indexOf("monster") > -1)
               {
                  _loc2_ = GameObject.FindGameObjectsWithTag("monster");
               }
               _loc18_ = 0;
               while(_loc18_ < _loc2_.length)
               {
                  _loc3_ = _loc2_[_loc18_];
                  if(_loc3_ && _loc14_ && _loc14_.parentGameObject == _loc3_)
                  {
                     _loc27_ = _loc3_;
                     break;
                  }
                  _loc18_++;
               }
               if(_loc27_)
               {
                  _loc10_ = 0;
                  _loc7_ = 0;
                  if(skill.summonCoord)
                  {
                     _loc10_ = skill.summonCoord.x;
                     _loc7_ = skill.summonCoord.y;
                  }
                  _loc6_ = _loc27_.Position.x + _loc10_ * _loc14_.DirectionX;
                  if(this.skill.useTargetOffset)
                  {
                     _loc6_ = _loc27_.Position.x + _loc10_ * _loc27_.DirectionX;
                  }
                  _loc13_ = _loc27_.Position.y + _loc7_;
               }
            }
            else if(skill.summonCoordType == 20)
            {
               _loc6_ += skill.summonCoord.x * _loc14_.DirectionX;
               _loc13_ += skill.summonCoord.y;
               if(_loc14_ && _loc14_.screenRangeConfigVo)
               {
                  if(_loc6_ <= _loc14_.screenRangeConfigVo.x + 100)
                  {
                     _loc6_ = _loc14_.screenRangeConfigVo.x + 100;
                  }
                  else if(_loc6_ >= _loc14_.screenRangeConfigVo.x + _loc14_.screenRangeConfigVo.width - 100)
                  {
                     _loc6_ = _loc14_.screenRangeConfigVo.x + _loc14_.screenRangeConfigVo.width - 100;
                  }
                  if(_loc13_ <= _loc14_.screenRangeConfigVo.y + 100)
                  {
                     _loc13_ = _loc14_.screenRangeConfigVo.y + 100;
                  }
                  else if(_loc13_ >= _loc14_.screenRangeConfigVo.y + _loc14_.screenRangeConfigVo.height - 100)
                  {
                     _loc13_ = _loc14_.screenRangeConfigVo.y + _loc14_.screenRangeConfigVo.height - 100;
                  }
               }
            }
            else if(skill.summonCoordType == 26 || skill.summonCoordType == 261 || skill.summonCoordType == 262 || skill.summonCoordType == 265 || skill.summonCoordType == 264)
            {
               _loc2_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(this._parent.gameObject);
               _loc16_ = 0;
               while(_loc16_ < _loc2_.length)
               {
                  _loc27_ = _loc2_[_loc16_];
                  if(_loc27_)
                  {
                     _loc25_ = new Point(0,0);
                     _loc25_ = _loc27_.localToGlobal(_loc25_);
                     _loc23_ = new Rectangle(0,0,940,590);
                     if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer)
                     {
                        break;
                     }
                     if(GameFrame.battleModelManager.levelInfo.Config.shareScreen == false)
                     {
                        break;
                     }
                     if(_loc23_.containsPoint(_loc25_))
                     {
                        break;
                     }
                     _loc27_ = null;
                  }
                  _loc16_++;
               }
               if(skill.summonCoordType == 261)
               {
                  _loc13_ = skill.summonCoord.y;
               }
               if(skill.summonCoordType == 262)
               {
                  _loc6_ = skill.summonCoord.x;
               }
               if(_loc27_)
               {
                  _loc6_ = _loc27_.Position.x;
                  _loc13_ = _loc27_.Position.y;
                  if(skill.summonCoordType == 261)
                  {
                     _loc13_ = skill.summonCoord.y;
                  }
                  if(skill.summonCoordType == 262)
                  {
                     _loc6_ = skill.summonCoord.x;
                  }
                  if(skill.summonCoordType == 265)
                  {
                     _loc6_ += skill.summonCoord.x;
                     _loc13_ += skill.summonCoord.y;
                     if(_loc14_ && _loc14_.screenRangeConfigVo)
                     {
                        if(_loc6_ <= _loc14_.screenRangeConfigVo.x + 100)
                        {
                           _loc6_ = _loc14_.screenRangeConfigVo.x + 100;
                        }
                        else if(_loc6_ >= _loc14_.screenRangeConfigVo.x + _loc14_.screenRangeConfigVo.width - 100)
                        {
                           _loc6_ = _loc14_.screenRangeConfigVo.x + _loc14_.screenRangeConfigVo.width - 100;
                        }
                        if(_loc13_ <= _loc14_.screenRangeConfigVo.y + 100)
                        {
                           _loc13_ = _loc14_.screenRangeConfigVo.y + 100;
                        }
                        else if(_loc13_ >= _loc14_.screenRangeConfigVo.y + _loc14_.screenRangeConfigVo.height - 100)
                        {
                           _loc13_ = _loc14_.screenRangeConfigVo.y + _loc14_.screenRangeConfigVo.height - 100;
                        }
                     }
                  }
               }
            }
            else if(skill.summonCoordType == 25)
            {
               _loc6_ = skill.summonCoord.x + _loc14_.screenRangeConfigVo.x;
               _loc13_ = skill.summonCoord.y + _loc14_.screenRangeConfigVo.y;
               _loc6_ += GameFrame.battleModelManager.getRandom("a") * skill.summonCoord.width;
               _loc13_ += GameFrame.battleModelManager.getRandom("a") * skill.summonCoord.height;
            }
            else if(skill.summonCoordType == 29)
            {
               _loc18_ = 0;
               while(_loc18_ < this.skill.summonCoordTemp.length)
               {
                  _loc22_ = this.skill.summonCoordTemp[_loc18_];
                  if(_loc22_.contains(_loc14_.Position.x,_loc14_.Position.y))
                  {
                     _loc6_ = this.skill.summonCoordTemp[_loc18_ + 1].x + _loc14_.screenRangeConfigVo.x;
                     _loc13_ = this.skill.summonCoordTemp[_loc18_ + 1].y + _loc14_.screenRangeConfigVo.y;
                     if(this.skill.data && this.skill.data.summonCoordScalexs)
                     {
                        this.skill.data.summonCoordScalexs;
                        _loc19_ = String(this.skill.data.summonCoordScalexs).split("|");
                        this.skill.summonCoordScalexs = new Vector.<int>();
                        _loc17_ = 0;
                        while(_loc17_ < _loc19_.length)
                        {
                           this.skill.summonCoordScalexs.push(int(_loc19_[_loc17_]));
                           _loc17_++;
                        }
                     }
                     if(this.skill.summonCoordScalexs && this.skill.summonCoordScalexs.length > 1)
                     {
                        fixScaleX = this.skill.summonCoordScalexs[_loc18_ + 1];
                        if(fixScaleX == 11)
                        {
                           fixScaleX = 1;
                        }
                        else if(fixScaleX == -11)
                        {
                           fixScaleX = -1;
                        }
                     }
                  }
                  _loc18_ += 2;
               }
            }
            else if(skill.summonCoordType == 112)
            {
               _loc27_ = BattleModelManager.getIns().getManMeCampByMinHp(_loc14_.campId);
               if(_loc27_)
               {
                  _loc10_ = 0;
                  _loc7_ = 0;
                  if(skill.summonCoord)
                  {
                     _loc10_ = skill.summonCoord.x;
                     _loc7_ = skill.summonCoord.y;
                  }
                  _loc6_ = _loc27_.Position.x + _loc10_ * _loc14_.DirectionX;
                  if(this.skill.useTargetOffset)
                  {
                     _loc6_ = _loc27_.Position.x + _loc10_ * _loc27_.DirectionX;
                  }
                  _loc13_ = _loc27_.Position.y + _loc7_;
               }
            }
            else
            {
               _loc26_ = TargetPosition.getPos(skill.summonCoordType,skill,_loc14_);
               if(_loc26_)
               {
                  _loc6_ = _loc26_.x;
                  _loc13_ = _loc26_.y;
                  _loc26_.dispose();
               }
            }
            _loc20_ = 1;
            _loc20_ = this.skill.scaleX;
            if(_loc20_ == 1 || _loc20_ == -1)
            {
               _loc20_ *= _loc14_.DirectionX;
            }
            else if(_loc20_ == 11)
            {
               _loc20_ = 1;
            }
            else if(_loc20_ == -11)
            {
               _loc20_ = -1;
            }
            if(this.skill.scaleByADKey)
            {
               _loc9_ = _loc14_.getComponent(ManFrameControl) as ManFrameControl;
               if(_loc9_)
               {
                  _loc21_ = _loc9_.getKeyA();
                  _loc24_ = _loc9_.getKeyD();
                  if(_loc21_)
                  {
                     _loc20_ = -1;
                  }
                  else if(_loc24_)
                  {
                     _loc20_ = 1;
                  }
               }
            }
            if(this.skill.useTargetDirection)
            {
               if(_loc27_)
               {
                  _loc20_ = _loc27_.DirectionX;
               }
            }
            if(this.skill.turnDirectionByTarget)
            {
               if(_loc27_)
               {
                  _loc8_ = 1;
                  if(_loc27_.Position.x < _loc14_.Position.x)
                  {
                     _loc8_ = -1;
                  }
                  _loc20_ = _loc8_;
               }
            }
            if(fixScaleX != 0)
            {
               _loc20_ = fixScaleX;
            }
            _loc14_.SetDirection(new Vector2D(_loc20_,0));
            if(this._parent)
            {
               this._parent.SetDirection(new Vector2D(_loc20_,0));
            }
            if(!(this.skill.turnDirectionByTarget && this.skill.summonCoord.x == 0 && this.skill.summonCoord.y == 0))
            {
               _loc14_.setPosition(Vector2D.weak(_loc6_,_loc13_));
               this.gameObject.setPosition(Vector2D.weak(_loc6_,_loc13_));
            }
            this.gameObject.SetDirection(new Vector2D(_loc20_,0));
            _loc15_ = this.gameObject.getComponent(CharEntity) as CharEntity;
            if(_loc15_)
            {
               _loc15_.onSkill11ResetPos(_loc6_,_loc13_);
            }
         }
         this.Destroy1();
      }
      
      override protected function Destroy1() : void
      {
         super.Destroy1();
      }
   }
}

