package com.wdcgame.engine.entitys.controls.skill
{
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.phys.HBRigidBody;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.Vector2D;
   import models.configs.CommonConfig;
   
   public class Skill7Control extends SkillControl
   {
      
      private var parentAtk:Number;
      
      public function Skill7Control(param1:CharEntity, param2:String, param3:SkillParam, param4:ManResourceVO, param5:Vector2D, param6:Vector2D, param7:int)
      {
         super(param1,param2,param3,param4,param5,param6,param7);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         if(this._parent && this._parent.userVo)
         {
            this.parentAtk = this._parent.userVo.allatk;
         }
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         var _loc6_:Array = null;
         var _loc10_:Array = null;
         var _loc11_:int = 0;
         var _loc3_:CharEntity = null;
         var _loc13_:Number = NaN;
         var _loc2_:Array = null;
         var _loc19_:Array = null;
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         var _loc12_:Array = null;
         _loc7_ = 0;
         var _loc20_:int = 0;
         var _loc18_:int = 0;
         var _loc5_:Array = null;
         var _loc16_:Array = null;
         var _loc15_:Array = null;
         var _loc17_:Number = NaN;
         var _loc14_:int = 0;
         var _loc4_:Array = null;
         _loc19_ = null;
         _loc2_ = null;
         _loc9_ = 0;
         _loc7_ = 0;
         var _loc8_:int = 0;
         7;
         if(param1.body == this.rigidbody && param1.otherBody is HBRigidBody == false)
         {
            _loc6_ = this.skill.buffTo1Ids;
            _loc10_ = this.skill.buffTo1LevInterval;
            if(_loc6_)
            {
               _loc2_ = _loc6_;
               _loc6_ = _loc6_.concat();
               _loc9_ = 0;
               if(this.skill.buffTo1RandCount && this.skill.buffTo1RandCount > 0)
               {
                  _loc19_ = MathUtils.randNum(0,_loc6_.length - 1);
                  _loc6_.length = 0;
                  _loc7_ = 0;
                  while(_loc7_ < _loc2_.length)
                  {
                     if(_loc7_ == _loc19_[_loc9_] && _loc9_ < this.skill.buffTo1RandCount)
                     {
                        _loc9_++;
                        _loc6_.push(int(_loc2_[_loc7_]));
                     }
                     _loc7_++;
                  }
                  _loc9_ = 0;
                  if(_loc10_ && _loc10_.length > 0)
                  {
                     _loc12_ = _loc10_;
                     _loc10_ = [];
                     _loc7_ = 0;
                     while(_loc7_ < _loc12_.length)
                     {
                        if(_loc7_ == _loc19_[_loc9_] && _loc9_ < this.skill.buffTo1RandCount)
                        {
                           _loc9_++;
                           _loc10_.push(int(_loc12_[_loc7_]));
                        }
                        _loc7_++;
                     }
                  }
               }
               _loc20_ = this.skill.skillConfig.getRealLevel();
               if(_loc20_ >= CommonConfig.maxSkillLevel)
               {
                  _loc20_ = CommonConfig.maxSkillLevel;
               }
               _loc18_ = 0;
               while(_loc18_ < _loc6_.length)
               {
                  if(_loc10_ && _loc10_.length > 0)
                  {
                     _loc6_[_loc18_] = int(_loc6_[_loc18_]) * 100 + int((_loc20_ - 1) / int(_loc10_[_loc18_])) + 1;
                  }
                  _loc18_++;
               }
               if(this._parent)
               {
                  _loc5_ = this._parent.getSecretSkillBuffToMyCamp(this.skill);
                  if(_loc5_.length > 0)
                  {
                     _loc6_ = _loc6_.concat(_loc5_);
                  }
               }
               _loc11_ = 0;
               while(_loc11_ < _loc6_.length)
               {
                  if(param1.otherGameObject.campId == this.gameObject.parentGameObject.campId)
                  {
                     _loc3_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
                     _loc13_ = Number(_loc6_[_loc11_]);
                     if(_loc3_)
                     {
                        BuffManager.getIns().createBuffs(_loc13_,this._parent,_loc3_,null,null,null,{"sendAtk":this.parentAtk});
                     }
                  }
                  _loc11_++;
               }
            }
            _loc16_ = this.skill.buffToMids;
            this.skill.buffToMid;
            if(_loc16_)
            {
               _loc11_ = 0;
               while(_loc11_ < _loc16_.length)
               {
                  _loc3_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
                  _loc13_ = this.skill.buffToMid;
                  if(_loc3_ && _loc3_.userVo.charId == int(_loc16_[_loc11_]))
                  {
                     BuffManager.getIns().createBuffs(_loc13_,this._parent,_loc3_,null,null,null,{"sendAtk":this.parentAtk});
                  }
                  _loc11_++;
               }
            }
            _loc15_ = this.skill.buffToMidRand || [];
            if(_loc15_.length > 2)
            {
               _loc17_ = Number(_loc15_[0]);
               _loc14_ = int(_loc15_[1]);
               _loc4_ = _loc15_.slice(2);
               _loc19_ = MathUtils.randNum(0,_loc4_.length - 1);
               _loc2_ = _loc4_.concat();
               _loc4_.length = 0;
               _loc9_ = 0;
               _loc7_ = 0;
               while(_loc7_ < _loc2_.length)
               {
                  if(_loc7_ == _loc19_[_loc9_] && _loc9_ < _loc14_)
                  {
                     _loc9_++;
                     _loc4_.push(int(_loc2_[_loc7_]));
                  }
                  _loc7_++;
               }
               _loc8_ = 0;
               while(_loc8_ < _loc4_.length)
               {
                  _loc3_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
                  if(_loc3_ && _loc3_.userVo.charId == _loc17_)
                  {
                     BuffManager.getIns().createBuffs(_loc4_[_loc8_],this._parent,_loc3_,null,null,null,{"sendAtk":this.parentAtk});
                  }
                  _loc8_++;
               }
            }
         }
      }
   }
}

