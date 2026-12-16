package prefabs.scripts.roles.wjs
{
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import prefabs.scripts.MonsterEntity;
   
   public class WJzz extends MonsterEntity
   {
      
      public function WJzz(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function onAnimationPlayCompleteAfter() : void
      {
         if(CurrentState == "skill1")
         {
            this.setSummon(null);
            this.gameObject.visible = false;
            this.userVo.isKillBySelf = true;
            this.userVo.SetHp(0);
         }
         super.onAnimationPlayCompleteAfter();
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         super.onAttacked(param1,param2,param3);
         if(param1.hasDamage == false)
         {
            return;
         }
         var _loc4_:WJ = this.GetParent() as WJ;
         if(_loc4_)
         {
            if(this.userVo.configVo.id == 2062)
            {
               BuffManager.getIns().createBuffs(74000401,_loc4_,param2);
               _loc4_.checkDU_74Full(param2);
            }
            else
            {
               BuffManager.getIns().createBuffs(74005701,_loc4_,param2);
            }
         }
      }
   }
}

