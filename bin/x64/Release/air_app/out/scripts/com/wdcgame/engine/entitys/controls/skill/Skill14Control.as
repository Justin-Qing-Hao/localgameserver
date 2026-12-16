package com.wdcgame.engine.entitys.controls.skill
{
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.Vector2D;
   import models.configs.CommonConfig;
   
   public class Skill14Control extends SkillControl
   {
      
      public function Skill14Control(param1:CharEntity, param2:String, param3:SkillParam, param4:ManResourceVO, param5:Vector2D, param6:Vector2D, param7:int)
      {
         super(param1,param2,param3,param4,param5,param6,param7);
      }
      
      override public function Awake() : void
      {
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc1_:CharEntity = null;
         super.Awake();
         14;
         var _loc4_:Array = getMybuff();
         if(this._parent && this._parent.userVo && (this._parent.userVo.isPvP || this._parent.userVo.isPvP2 || this._parent.userVo.isQc))
         {
            _loc2_ = this.getPvpMybuff();
            if(_loc2_)
            {
               _loc4_ = _loc2_;
            }
         }
         if(_loc4_)
         {
            if(this._parent)
            {
               _loc3_ = this._parent.getSecretSkillBuffToMyCamp(this.skill);
               if(_loc3_.length > 0)
               {
                  _loc4_ = _loc4_.concat(_loc3_);
               }
            }
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc1_ = this._parent;
               if(_loc1_)
               {
                  if(skill.myBuffToAll)
                  {
                     BuffManager.getIns().createBuffs(_loc4_[_loc5_],this._parent,null);
                  }
                  else
                  {
                     BuffManager.getIns().createBuffs(_loc4_[_loc5_],this._parent,_loc1_);
                  }
               }
               _loc5_++;
            }
         }
         Destroy1();
      }
      
      private function getMybuff() : Array
      {
         var _loc1_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:Array = null;
         var _loc2_:Array = this.skill.myBuffLevInterval;
         var _loc4_:Array = this.skill.myBuff;
         var _loc6_:int = this.skill.skillConfig.getRealLevel();
         if(_loc6_ < 1)
         {
            _loc6_ = 1;
         }
         if(_loc6_ >= CommonConfig.maxSkillLevel)
         {
            _loc6_ = CommonConfig.maxSkillLevel;
         }
         if(_loc4_ && _loc4_.length > 0)
         {
            _loc1_ = [];
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               if(!_loc2_)
               {
                  throw new Error("myBuffLevInterval=null",this.skill.skillConfig.id);
               }
               _loc1_.push(_loc4_[_loc5_] * 100 + int((_loc6_ - 1) / _loc2_[_loc5_]) + 1);
               _loc5_++;
            }
            if(this._parent)
            {
               _loc3_ = this._parent.getSecretSkillBuffToMyCamp14(this.skill,false);
               if(_loc3_.length > 0)
               {
                  _loc1_ = _loc1_.concat(_loc3_);
               }
            }
         }
         return _loc1_;
      }
      
      private function getPvpMybuff() : Array
      {
         var _loc1_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:Array = null;
         var _loc2_:Array = this.skill.pvpMyBuffLevInterval;
         var _loc4_:Array = this.skill.pvpMyBuff;
         var _loc6_:int = this.skill.skillConfig.getRealLevel();
         if(_loc6_ < 1)
         {
            _loc6_ = 1;
         }
         if(_loc6_ >= CommonConfig.maxSkillLevel)
         {
            _loc6_ = CommonConfig.maxSkillLevel;
         }
         if(_loc4_ && _loc4_.length > 0)
         {
            _loc1_ = [];
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               if(!_loc2_)
               {
                  throw new Error("myBuffLevInterval=null",this.skill.skillConfig.id);
               }
               _loc1_.push(_loc4_[_loc5_] * 100 + int((_loc6_ - 1) / _loc2_[_loc5_]) + 1);
               _loc5_++;
            }
            if(this._parent)
            {
               _loc3_ = this._parent.getSecretSkillBuffToMyCamp14(this.skill,true);
               if(_loc3_.length > 0)
               {
                  _loc1_ = _loc1_.concat(_loc3_);
               }
            }
         }
         return _loc1_;
      }
      
      override protected function Destroy1() : void
      {
         super.Destroy1();
      }
   }
}

