package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import models.vo.PetUserVO;
   import models.vo.pet.PetFacadeVo;
   import prefabs.scripts.MonsterEntity;
   
   public class E170931301 extends MonsterEntity
   {
      
      private var _skillCd:int = 0;
      
      public function E170931301(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         super.onAttacked(param1,param2,param3);
      }
      
      override public function onHurted(param1:EntityBase, param2:SkillParam, param3:AttackInfoVO) : void
      {
         var _loc7_:Number = NaN;
         var _loc4_:int = 0;
         var _loc8_:PetUserVO = null;
         var _loc5_:PetFacadeVo = null;
         var _loc6_:SkillConfigVO = null;
         super.onHurted(param1,param2,param3);
         if(this._skillCd <= 0)
         {
            _loc7_ = GameFrame.battleModelManager.getRandom("");
            _loc4_ = 4108910;
            _loc8_ = this.userVo as PetUserVO;
            if(_loc8_ && _loc8_.getFacadeVo())
            {
               _loc5_ = _loc8_.getFacadeVo();
               if(_loc5_.id == 239010082)
               {
                  _loc4_ = 4108911;
               }
            }
            _loc6_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc4_);
            if(_loc7_ < _loc6_.custom.random)
            {
               this.RelaseSkill(_loc6_,this.GetPosition().clone(),this.GetDirection().clone());
               this._skillCd = _loc6_.custom.cd;
            }
         }
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         this._skillCd--;
         if(this._skillCd < 0)
         {
            this._skillCd = 0;
         }
      }
   }
}

