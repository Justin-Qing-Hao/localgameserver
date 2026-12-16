package com.wdcgame.engine.entitys.controls.skill
{
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.Vector2D;
   import models.configs.CommonConfig;
   
   public class Skill10Control extends SkillControl
   {
      
      public function Skill10Control(param1:CharEntity, param2:String, param3:SkillParam, param4:ManResourceVO, param5:Vector2D, param6:Vector2D, param7:int)
      {
         super(param1,param2,param3,param4,param5,param6,param7);
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         var _loc2_:CharEntity = null;
         var _loc9_:Number = NaN;
         var _loc13_:int = 0;
         var _loc10_:Array = null;
         var _loc6_:int = 0;
         var _loc8_:Array = null;
         var _loc4_:Array = null;
         _loc13_ = 0;
         var _loc3_:Array = null;
         var _loc12_:int = 0;
         var _loc5_:int = 0;
         var _loc11_:int = 0;
         _loc4_ = null;
         10;
         var _loc7_:int = 0;
         if(param1.body == this.rigidbody)
         {
            if(param1.otherGameObject.campId > 0)
            {
               this.skill.buffId;
               if(param1.otherGameObject.campId == this.gameObject.parentGameObject.campId && this.skill.buffTo1Ids)
               {
                  _loc13_ = this.skill.skillConfig.getRealLevel();
                  if(_loc13_ >= CommonConfig.maxSkillLevel)
                  {
                     _loc13_ = CommonConfig.maxSkillLevel;
                  }
                  _loc10_ = [];
                  _loc6_ = 0;
                  while(_loc6_ < this.skill.buffTo1Ids.length)
                  {
                     _loc9_ = Number(this.skill.buffTo1Ids[_loc6_]);
                     _loc8_ = this.skill.buffTo1LevInterval;
                     if(_loc8_ && _loc8_.length > 0)
                     {
                        _loc9_ = _loc9_ * 100 + int((_loc13_ - 1) / _loc8_[_loc6_]) + 1;
                     }
                     _loc10_.push(_loc9_);
                     _loc6_++;
                  }
                  if(_parent)
                  {
                     _loc4_ = _parent.getSecretSkillRangeBuff(this.skill,1);
                     if(_loc4_.length > 0)
                     {
                        _loc10_ = _loc10_.concat(_loc4_);
                     }
                  }
                  _loc7_ = 0;
                  while(_loc7_ < _loc10_.length)
                  {
                     _loc2_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
                     if(!(!_loc2_ && (param1.otherGameObject.isDie || param1.otherGameObject.deleted)))
                     {
                        if(!(_loc2_ && this.skill.noEffectWuDi && _loc2_.isWudi()))
                        {
                           _loc9_ = Number(_loc10_[_loc7_]);
                           BuffManager.getIns().createBuffs(_loc9_,this.gameObject,_loc2_);
                        }
                     }
                     _loc7_++;
                  }
               }
               if(param1.otherGameObject.campId != this.gameObject.parentGameObject.campId && this.skill.buffTo2Ids)
               {
                  if(skill.campId > 0)
                  {
                     if(param1.otherGameObject.campId != skill.campId)
                     {
                        return;
                     }
                  }
                  _loc13_ = this.skill.skillConfig.getRealLevel();
                  if(_loc13_ >= CommonConfig.maxSkillLevel)
                  {
                     _loc13_ = CommonConfig.maxSkillLevel;
                  }
                  _loc3_ = [];
                  _loc12_ = 0;
                  while(_loc12_ < this.skill.buffTo2Ids.length)
                  {
                     _loc9_ = Number(this.skill.buffTo2Ids[_loc12_]);
                     if(this.skill.buffTo2LevInterval)
                     {
                        _loc5_ = 0;
                        while(_loc5_ < this.skill.buffTo2LevInterval.length)
                        {
                           _loc11_ = int(this.skill.buffTo2LevInterval[_loc5_]);
                           if(_loc11_ > 0 && _loc5_ == _loc12_)
                           {
                              _loc9_ = _loc9_ * 100 + int((_loc13_ - 1) / _loc11_) + 1;
                              break;
                           }
                           _loc5_++;
                        }
                     }
                     _loc3_.push(_loc9_);
                     _loc12_++;
                  }
                  if(_parent)
                  {
                     _loc4_ = _parent.getSecretSkillRangeBuff(this.skill,2);
                     if(_loc4_.length > 0)
                     {
                        _loc3_ = _loc3_.concat(_loc4_);
                     }
                  }
                  _loc7_ = 0;
                  while(_loc7_ < _loc3_.length)
                  {
                     _loc9_ = Number(_loc3_[_loc7_]);
                     _loc2_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
                     if(!(_loc2_ && _loc2_.summonSkill && _loc2_.summonSkill.isSummonItem))
                     {
                        if(!(_loc2_ && _loc2_.summonSkill && _loc2_.manConfig.id == 2031))
                        {
                           if(!(_loc2_ && this.skill.noEffectWuDi && _loc2_.isWudi()))
                           {
                              BuffManager.getIns().createBuffs(_loc9_,this.gameObject,_loc2_);
                           }
                        }
                     }
                     _loc7_++;
                  }
               }
               this.skill.collision2d = param1;
               this._parent.OnSensorEnterBySkill10(this.skill,param1.otherGameObject);
            }
         }
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         var _loc3_:int = 0;
         var _loc2_:CharEntity = null;
         super.OnSensorExit(param1);
         if(param1.body == this.rigidbody)
         {
            if(this.skill.removeExit == false)
            {
               return;
            }
            if(param1.otherGameObject.deleted)
            {
               return;
            }
            if(param1.otherGameObject.campId > 0)
            {
               _loc3_ = 0;
               if(param1.otherGameObject.campId == this.gameObject.parentGameObject.campId && this.skill.buffTo1Ids)
               {
                  _loc3_ = 0;
                  while(_loc3_ < this.skill.buffTo1Ids.length)
                  {
                     _loc2_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
                     BuffManager.getIns().removeEntityBuffBySend(this.gameObject,_loc2_);
                     _loc3_++;
                  }
               }
               if(param1.otherGameObject.campId != this.gameObject.parentGameObject.campId && this.skill.buffTo2Ids)
               {
                  _loc3_ = 0;
                  while(_loc3_ < this.skill.buffTo2Ids.length)
                  {
                     _loc2_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
                     if(_loc2_)
                     {
                        BuffManager.getIns().removeEntityBuffBySend(this.gameObject,_loc2_);
                     }
                     _loc3_++;
                  }
               }
            }
         }
      }
      
      override protected function Destroy1() : void
      {
         if(this.skill.removeExit)
         {
            BuffManager.getIns().removeEntityBuffBySend(this.gameObject,null);
         }
         super.Destroy1();
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         if(this.skill.removeExit)
         {
            BuffManager.getIns().removeEntityBuffBySend(this.gameObject,null);
         }
      }
      
      override public function Destroy() : void
      {
         if(this.skill.removeExit)
         {
            BuffManager.getIns().removeEntityBuffBySend(this.gameObject,null);
         }
         super.Destroy();
      }
      
      override protected function DestroyOnAnimationComplete() : void
      {
         super.DestroyOnAnimationComplete();
         this._parent.OnSkill10DestroyOnAnimationComplete();
      }
   }
}

