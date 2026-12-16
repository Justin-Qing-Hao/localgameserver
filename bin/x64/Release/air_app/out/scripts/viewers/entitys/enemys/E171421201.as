package viewers.entitys.enemys
{
   import com.wdcgame.engine.model.DamageInfoParam;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E171421201 extends MonsterEntity
   {
      
      private static const skill13Ids:Array = [4113120,5113110,4113130,5113120,4113410,5113410];
      
      private var _stacks:Array = [];
      
      public function E171421201(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      private function tttt() : void
      {
         ToAttack("skill2");
      }
      
      override public function OnCalDamageAfterBySelf(param1:DamageInfoParam, param2:SkillParam) : void
      {
         var _loc3_:Number = NaN;
         super.OnCalDamageAfterBySelf(param1,param2);
         if(skill13Ids.indexOf(param2.skillConfig.id) > -1)
         {
            _loc3_ = this.getRatio();
            param1.value *= _loc3_;
         }
      }
      
      override public function addBuffVo(param1:BuffVO) : void
      {
         var _loc2_:Number = NaN;
         super.addBuffVo(param1);
         if(param1 && param1.type == 118)
         {
            _loc2_ = this.getRatio();
            if(isNaN(param1.config.attributeV10))
            {
               param1.config.attributeV10 = param1.config.attributeV1;
            }
            param1.config.attributeV1 = param1.config.attributeV10 * _loc2_;
         }
      }
      
      override public function updateBuffVo(param1:BuffVO) : void
      {
         var _loc2_:Number = NaN;
         super.updateBuffVo(param1);
         if(param1 && param1.type == 19)
         {
            _loc2_ = this.getRatio();
            this.userVo.updatePropertyByBuff(-param1.value,"dmgRate");
            param1.value *= _loc2_;
            this.userVo.updatePropertyByBuff(param1.value,"dmgRate");
         }
      }
      
      protected function getRatio() : Number
      {
         return (1 - this.userVo.hp / this.userVo.allhpMax) * 0.45 + 0.8;
      }
   }
}

