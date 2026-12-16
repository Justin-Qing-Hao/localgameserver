package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.SimpleTextLog;
   import models.configs.CommonConfig;
   import models.vo.PetUserVO;
   import models.vo.pet.PetFacadeVo;
   import prefabs.scripts.HorseEntity;
   import prefabs.scripts.ManEntity;
   
   public class E171922201 extends HorseEntity
   {
      
      private var _child:GameObject;
      
      private var skillPassive:Object;
      
      public function E171922201(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         if(this.manConfig.custom.skillPassive)
         {
            skillPassive = this.manConfig.custom.skillPassive;
         }
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         super.OnSummon(param1);
         param1.zSort = this.gameObject.zSort + 1;
         GameObject.Sort();
         var _loc2_:ManEntity = param1.getComponent(ManEntity) as ManEntity;
         if(_loc2_ && _loc2_.userVo && _loc2_ is E1710121)
         {
            this.setChildHp(param1,_loc2_);
         }
         else
         {
            this._child = param1;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:ManEntity = null;
         super.doInAdvance(param1);
         if(skillPassive)
         {
            if(skillPassive.waitCd > 0)
            {
               skillPassive.waitCd -= param1;
               if(skillPassive.waitCd <= 0)
               {
                  skillPassive.cd = skillPassive.interval + param1;
               }
            }
            if(skillPassive.waitCd <= 0)
            {
               skillPassive.cd += param1;
               if(skillPassive.cd >= skillPassive.interval)
               {
                  skillPassive.cd -= skillPassive.interval;
                  this.releaseSkillPassive();
               }
            }
         }
         if(this._child)
         {
            _loc2_ = this._child.getComponent(ManEntity) as ManEntity;
            if(_loc2_ && _loc2_.userVo && _loc2_ is E1710121)
            {
               this.setChildHp(this._child,_loc2_);
               this._child = null;
            }
         }
      }
      
      private function releaseSkillPassive() : void
      {
         var _loc4_:PetUserVO = null;
         var _loc2_:Array = null;
         var _loc3_:PetFacadeVo = null;
         if(skillPassive)
         {
            _loc4_ = this.userVo as PetUserVO;
            _loc2_ = skillPassive.addBuffs;
            if(_loc4_ && _loc4_.getFacadeVo())
            {
               _loc3_ = _loc4_.getFacadeVo();
               for(var _loc1_:int in this.manConfig.custom.facadeId)
               {
                  if(_loc3_.id == _loc1_)
                  {
                     _loc2_ = this.manConfig.custom.facadeId[_loc1_].addBuffs;
                     break;
                  }
               }
            }
            this.addBuffs(_loc2_);
         }
      }
      
      private function addBuffs(param1:Array) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            BuffManager.getIns().createBuffs(param1[_loc2_],this,this);
            _loc2_++;
         }
      }
      
      private function setChildHp(param1:GameObject, param2:ManEntity) : void
      {
         var _loc8_:Number = NaN;
         var _loc9_:PetUserVO = null;
         param2.userVo.addXpUservo = this.userVo;
         param2.userVo.CloneUvoProperty(this.userVo);
         var _loc14_:Number = Number(param2.userVo.configVo.custom.fixarg1);
         var _loc13_:Number = Number(param2.userVo.configVo.custom.fixarg2);
         var _loc12_:Number = Number(param2.userVo.configVo.custom.fixarg3);
         var _loc10_:Number = Number(param2.userVo.configVo.custom.fixarg4);
         SimpleTextLog.getIns().log("m.uservo.hpmax11111111===",this.userVo.allhpMax);
         var _loc4_:SkillConfigVO = this.userVo.configVo.skills["skill3"];
         var _loc5_:int = _loc4_.getRealLevel() - 1;
         var _loc6_:Number = 1;
         if(this.userVo.isPetPk && this.userVo.isPk)
         {
            _loc6_ = CommonConfig.petpkHpMaxQualificationIndex;
         }
         if(this.userVo.isPetBrawl && this.userVo.isPk)
         {
            _loc6_ = CommonConfig.petBattleHpMaxQualificationIndex;
         }
         var _loc11_:GameObject = this.getManMeCampByMinHp(this.userVo.campId);
         if(_loc11_ && _loc11_.tag == "player")
         {
            _loc11_.buffTagetType;
            _loc8_ = this.userVo.allhpMax;
            _loc9_ = this.userVo as PetUserVO;
            if(_loc9_ && _loc9_.petUserVo && _loc9_.petUserVo.beforeHetiAttr)
            {
               _loc8_ = Number(_loc9_.petUserVo.beforeHetiAttr["hpMax"]);
            }
            param2.userVo.hpMax = _loc8_ * (_loc12_ + _loc5_ * _loc10_);
            param2;
         }
         else
         {
            param2.userVo.hpMax = this.userVo.allhpMax * (_loc14_ + _loc5_ * _loc13_);
         }
         param2.userVo.hp = param2.userVo.allhpMax;
         SimpleTextLog.getIns().log("m.uservo.hpmax22222222====",param2.userVo.hpMax);
         for each(var _loc3_:SkillConfigVO in param2.userVo.configVo.skills)
         {
            _loc3_.level = _loc4_.getRealLevel();
         }
         param2.SetHuDunToTarget(_loc11_,_loc11_.Id == this.gameObject.Id);
         var _loc7_:Boolean = _loc11_.Id == this.gameObject.Id;
         if(_loc7_)
         {
         }
      }
      
      public function getManMeCampByMinHp(param1:int) : GameObject
      {
         var _loc4_:GameObject = null;
         var _loc3_:GameObject = null;
         var _loc9_:int = 0;
         var _loc5_:CharEntity = null;
         var _loc7_:Number = NaN;
         var _loc2_:Number = 1.7976931348623157e+308;
         var _loc8_:Vector.<GameObject> = GameFrame.battleModelManager.getManMeCamp(param1);
         var _loc6_:Vector.<GameObject> = new Vector.<GameObject>();
         _loc9_ = 0;
         while(_loc9_ < _loc8_.length)
         {
            _loc3_ = _loc8_[_loc9_];
            if(_loc3_.tags.indexOf("man") > -1)
            {
               _loc5_ = _loc3_.getComponent(CharEntity) as CharEntity;
               if(_loc5_ && _loc5_.userVo)
               {
                  _loc7_ = _loc5_.userVo.hp / _loc5_.userVo.allhpMax;
                  if(_loc7_ < _loc2_)
                  {
                     _loc4_ = _loc3_;
                     _loc2_ = _loc7_;
                  }
               }
            }
            _loc9_++;
         }
         return _loc4_;
      }
   }
}

