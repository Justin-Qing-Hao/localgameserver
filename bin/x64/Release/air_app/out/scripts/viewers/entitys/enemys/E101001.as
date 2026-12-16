package viewers.entitys.enemys
{
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import prefabs.scripts.MonsterEntity;
   
   public class E101001 extends MonsterEntity
   {
      
      public function E101001(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this.GetHitWall())
         {
            this.onSummonIdleTimeUp();
         }
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         super.onAttacked(param1,param2,param3);
         this.onSummonIdleTimeUp();
      }
      
      override public function onHurted(param1:EntityBase, param2:SkillParam, param3:AttackInfoVO) : void
      {
         super.onHurted(param1,param2,param3);
      }
   }
}

