package viewers.entitys.enemys
{
   import com.wdcgame.display.components.BuffEffectEntity;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.engine.model.proxy.SkillProxy;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.CommandModelManager;
   import prefabs.scripts.MonsterEntity;
   
   public class E171521201 extends MonsterEntity
   {
      
      private var currBuff:BuffVO;
      
      private var _huDun:Number = 0;
      
      private var _huDunResId:int;
      
      private var _huDunBuff:BuffVO;
      
      private var _buffEff:BuffEffectEntity;
      
      public function E171521201(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc5_:Vector.<SkillParam> = undefined;
         var _loc7_:Object = null;
         var _loc3_:* = null;
         var _loc8_:Vector.<GameObject> = undefined;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc6_:CharEntity = null;
         var _loc4_:Number = NaN;
         super.ToAttack(param1,param2);
         if(CurrentState == "skill3")
         {
            _loc5_ = SkillProxy.BuildSKillParam(this.getSkillByAc(param1));
            if(this.getSkillByAc(param1))
            {
               _loc7_ = this.getSkillByAc(param1).custom;
               if(!_loc7_)
               {
                  return;
               }
            }
            _loc9_ = 0;
            _loc8_ = GameObject.FindGameObjectsByCampId(this.userVo.campId);
            _loc8_ = _loc8_.sort(this.sortFunc);
            _loc10_ = this.getSkillByAc(param1).getRealLevel();
            _loc9_ = 0;
            while(_loc9_ < _loc8_.length)
            {
               if(_loc8_[_loc9_].tags.indexOf("man") >= 0)
               {
                  _loc6_ = _loc8_[_loc9_].getComponent(CharEntity) as CharEntity;
                  if(_loc6_)
                  {
                     _loc4_ = _loc6_.userVo.hp / _loc6_.userVo.allhpMax;
                     if(_loc8_[_loc9_].tags.indexOf("player") > -1)
                     {
                        if(_loc4_ > _loc7_.hp_greaterthan.roleHp)
                        {
                           this.addBuffBySkill1(_loc7_.hp_greaterthan,_loc10_,_loc6_);
                        }
                        else if(_loc4_ <= _loc7_.hp_lessthan.roleHp)
                        {
                           this.addBuffBySkill1(_loc7_.hp_lessthan,_loc10_,_loc6_);
                        }
                     }
                     else if(_loc4_ > _loc7_.hp_greaterthan.hp)
                     {
                        this.addBuffBySkill1(_loc7_.hp_greaterthan,_loc10_,_loc6_);
                     }
                     else if(_loc4_ <= _loc7_.hp_lessthan.hp)
                     {
                        this.addBuffBySkill1(_loc7_.hp_lessthan,_loc10_,_loc6_);
                     }
                  }
               }
               _loc9_++;
            }
         }
      }
      
      private function addBuffBySkill1(param1:Object, param2:int, param3:CharEntity) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < param1.buffs.length)
         {
            _loc4_ = int(param1.buffs[_loc5_]);
            _loc4_ = _loc4_ * 100 + int((param2 - 1) / param1.buffLevInterval) + 1;
            BuffManager.getIns().createBuffs(_loc4_,this.gameObject,param3);
            _loc5_++;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         this.addHpByBuff(param1);
      }
      
      override public function toWushuan() : void
      {
         var _loc3_:Object = null;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(GameData.isRelease == false && GameData.uid == 100)
         {
            this.userVo.xp = this.userVo.xpMax;
         }
         super.toWushuan();
         var _loc4_:Boolean = CurrentState == "aoyiSkill";
         if(_loc4_ == true)
         {
            if(this.getSkillByAc("aoyiSkill"))
            {
               _loc3_ = this.getSkillByAc("aoyiSkill").custom;
               if(!_loc3_)
               {
                  return;
               }
            }
            this._huDunResId = _loc3_.dunResourceId;
            if(!_huDunBuff)
            {
               _huDunBuff = new BuffVO();
               _huDunBuff.config = new BuffConfigVO();
               _huDunBuff.config.resourceId = _loc3_.dunResourceId;
               this._buffEff = new BuffEffectEntity(_huDunBuff);
               this.gameObject.Display.addChild(this._buffEff);
               this._buffEff.visible = false;
            }
            _loc5_ = this.getSkillByAc("aoyiSkill").getRealLevel();
            _loc2_ = int(_loc3_.buffs[0]);
            _loc1_ = int(_loc3_.buffLevInterval[0]);
            _loc2_ = _loc2_ * 100 + int((_loc5_ - 1) / _loc1_) + 1;
            if(!currBuff)
            {
               currBuff = new BuffVO();
            }
            currBuff.currentTime = 0;
            currBuff.config = BuffManager.getIns().getBuffConfigById(_loc2_);
            currBuff.totalTime = currBuff.config.totalTime;
            currBuff.interval = currBuff.config.interval;
         }
      }
      
      private function addHpByBuff(param1:Number) : void
      {
         if(!currBuff)
         {
            return;
         }
         if(currBuff.currentTime >= currBuff.totalTime)
         {
            return;
         }
         currBuff.currentTime += param1;
         if(currBuff.interval > 0)
         {
            if(currBuff.currentTime < currBuff.interval)
            {
               return;
            }
            currBuff.currentTime -= currBuff.interval;
            currBuff.totalTime -= currBuff.interval;
         }
         var _loc3_:BuffConfigVO = this.currBuff.config;
         var _loc2_:int = 0;
         _loc2_ = _loc3_.attributeV1 * this.userVo.allhpMax + _loc3_.attributeV3;
         if(this.userVo.isQc || this.userVo.isPk || this.userVo.isPvP)
         {
            if(this.userVo.isPetPk)
            {
               _loc2_ *= CommonConfig.petpkReHpMaxQualificationIndex;
            }
            else if(this.userVo.isPetBrawl)
            {
               _loc2_ *= CommonConfig.petBattleReHpMaxQualificationIndex;
            }
            else if(this.userVo.isPvP2)
            {
               if(_loc3_.isMulPVPreHp)
               {
                  _loc2_ = _loc3_.attributeV1 * this.userVo.allhpMax + _loc3_.attributeV3 * CommonConfig.PVP2reHpQualificationIndex;
               }
            }
            else if(this.userVo.isPvP || this.userVo.isQc || this.userVo.isPk)
            {
               if(_loc3_.isMulPVPreHp)
               {
                  _loc2_ = _loc3_.attributeV1 * this.userVo.allhpMax + _loc3_.attributeV3 * CommonConfig.PVPreHpQualificationIndex;
               }
            }
            else
            {
               _loc2_ *= CommonConfig.pkHpMaxQualificationIndex;
            }
         }
         if(_loc2_ > 0)
         {
            _loc2_ = this.userVo.getHpValue(_loc2_);
         }
         this.userVo.updatePropertyByBuff(_loc2_,_loc3_.attributeT);
         var _loc4_:Number = _loc2_;
         if(_loc2_ < 0)
         {
            _loc4_ = -_loc2_;
            if(_loc2_ + this.userVo.hp < 0)
            {
               _loc4_ -= this.userVo.hp;
            }
         }
         if(_loc2_ > 0 && _loc2_ + this.userVo.hp >= this.userVo.allhpMax)
         {
            _huDun += _loc2_ + this.userVo.hp - this.userVo.allhpMax;
            _buffEff.visible = true;
         }
         this.userVo.updateHP(_loc2_,false,"BuffType.ZU_FU2" + _loc3_.id);
         if(_loc2_ < 0)
         {
            GameFrame.battleModelManager.logPetPk(this.userVo,_loc4_);
         }
         if(_loc3_.showValueOnHead)
         {
            CommandModelManager.showAddHpNumber(this,_loc2_,_loc3_.numOffset);
         }
      }
      
      override public function CalLastDamge(param1:Number) : Number
      {
         if(_huDun > 0)
         {
            _huDun -= param1;
            if(_huDun >= 0)
            {
               param1 = 0;
            }
            else
            {
               param1 = -_huDun;
               _huDun = 0;
               _buffEff.visible = false;
            }
         }
         return super.CalLastDamge(param1);
      }
      
      private function sortFunc(param1:GameObject, param2:GameObject) : int
      {
         var _loc3_:int = getzsort(param1);
         var _loc4_:int = getzsort(param2);
         return _loc3_ - _loc4_;
      }
      
      private function getzsort(param1:GameObject) : int
      {
         if(param1.tag == "player")
         {
            return 1;
         }
         if(param1.tag == "monster")
         {
            return 2;
         }
         if(param1.tag == "pet")
         {
            return 3;
         }
         if(param1.tag == "horse")
         {
            return 4;
         }
         return 0;
      }
   }
}

