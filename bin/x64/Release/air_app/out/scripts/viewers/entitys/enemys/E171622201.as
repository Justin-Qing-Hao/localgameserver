package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.utils.SimpleTextLog;
   import models.managers.UserModelManager;
   import models.vo.ExpConfigVO;
   import models.vo.PetUserVO;
   import models.vo.pet.PetFacadeVo;
   import prefabs.scripts.HorseEntity;
   
   public class E171622201 extends HorseEntity
   {
      
      public function E171622201(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function getFixedAdditional2(param1:SkillParam, param2:EntityBase, param3:EntityBase) : Number
      {
         var _loc4_:Number = 1;
         var _loc6_:Number = Number(this.manConfig.custom.A || 1);
         var _loc7_:Number = Number(this.manConfig.custom.B || 1);
         var _loc8_:ExpConfigVO = UserModelManager.getIns().getExpConfig(param3.userVo.level);
         if(_loc8_)
         {
            _loc4_ = _loc8_.hitAttribute;
         }
         var _loc5_:Number = (this.userVo.allhit * _loc6_ - param3.userVo.alldodge) / _loc4_;
         _loc4_ = Math.min(Math.max(_loc5_,0),_loc7_);
         SimpleTextLog.getIns().log2("  伤害提升=" + _loc4_);
         125;
         return _loc4_;
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         super.ToAttack(param1,param2);
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         super.toAttack(param1,param2);
         if(this.manConfig.custom.skillPassive)
         {
            releaseSkillPassive();
         }
         if(CurrentState == "skill2")
         {
            removeBuff125();
            releaseSkil2();
         }
      }
      
      private function releaseSkil2() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Object = this.getSkillByAc("skill2").custom;
         if(_loc1_)
         {
            _loc2_ = int(this.userVo.configVo.skills["skill2"].getRealLevel());
            addBuffBySkill1(_loc1_.campIdMeBuffs,_loc1_.campIdMeBuffLevIntervals || [],this,_loc2_);
            releaseSkillPassive2(_loc1_.campId1Buffs,_loc1_.campId1BuffLevIntervals || [],_loc2_);
         }
      }
      
      private function removeBuff125() : void
      {
         var _loc1_:* = null;
         var _loc4_:Vector.<GameObject> = undefined;
         var _loc3_:CharEntity = null;
         var _loc2_:BuffVO = null;
         var _loc5_:int = 0;
         _loc4_ = GameObject.FindGameObjectsByCampId(this.userVo.campId);
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            if(_loc4_[_loc5_].tags.indexOf("man") >= 0)
            {
               _loc3_ = _loc4_[_loc5_].getComponent(CharEntity) as CharEntity;
               if(_loc3_)
               {
                  _loc2_ = BuffManager.getIns().getBuffByType(_loc3_,125);
                  if(_loc2_)
                  {
                     BuffManager.getIns().delBuff(_loc2_);
                  }
               }
            }
            _loc5_++;
         }
      }
      
      private function releaseSkillPassive() : void
      {
         var _loc4_:PetFacadeVo = null;
         var _loc8_:int = 0;
         var _loc3_:Object = null;
         var _loc7_:PetUserVO = this.userVo as PetUserVO;
         var _loc6_:Object = this.manConfig.custom.skillPassive[0];
         if(_loc7_ && _loc7_.getFacadeVo())
         {
            _loc4_ = _loc7_.getFacadeVo();
            _loc8_ = 1;
            while(_loc8_ < this.manConfig.custom.skillPassive.length)
            {
               _loc3_ = this.manConfig.custom.skillPassive[_loc8_];
               if(_loc3_.facadeId == _loc4_.id)
               {
                  _loc6_ = _loc3_;
                  break;
               }
               _loc8_++;
            }
         }
         var _loc5_:int = int(_loc6_.buffId);
         var _loc1_:int = int(_loc6_.buffCount || 2);
         addBuffBySkill1([_loc5_],[],this,1);
         var _loc2_:BuffVO = BuffManager.getIns().getEntityBuffByBuffConfigId(this,_loc5_);
         if(_loc2_ && _loc2_.childrens && _loc2_.childrens.length + 1 >= _loc1_)
         {
            releaseSkillPassive2(_loc6_.campId1Buffs || [],_loc6_.campId1BuffLevIntervals || [],1);
            addBuffBySkill1(_loc6_.campIdMeBuffs,_loc6_.campIdMeBuffLevIntervals || [],this,1);
            BuffManager.getIns().delBuff(_loc2_);
         }
      }
      
      private function releaseSkillPassive2(param1:Array, param2:Array, param3:int) : void
      {
         var _loc4_:* = null;
         var _loc7_:Vector.<GameObject> = undefined;
         var _loc6_:CharEntity = null;
         var _loc5_:Number = NaN;
         var _loc8_:int = 0;
         _loc7_ = GameObject.FindGameObjectsByCampId(this.userVo.campId);
         _loc8_ = 0;
         while(_loc8_ < _loc7_.length)
         {
            if(_loc7_[_loc8_].tags.indexOf("man") >= 0)
            {
               _loc6_ = _loc7_[_loc8_].getComponent(CharEntity) as CharEntity;
               if(_loc6_)
               {
                  _loc5_ = _loc6_.userVo.hp / _loc6_.userVo.allhpMax;
                  if(_loc7_[_loc8_].tags.indexOf("player") <= -1)
                  {
                  }
                  addBuffBySkill1(param1,param2,_loc6_,param3);
               }
            }
            _loc8_++;
         }
      }
      
      private function addBuffBySkill1(param1:Array, param2:Array, param3:CharEntity, param4:int) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc5_ = int(param1[_loc6_]);
            if(param2.length > 0)
            {
               _loc5_ = _loc5_ * 100 + int((param4 - 1) / param2[_loc6_]) + 1;
            }
            BuffManager.getIns().createBuffs(_loc5_,this.gameObject,param3);
            _loc6_++;
         }
      }
   }
}

