package viewers.entitys.enemys
{
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import prefabs.scripts.MonsterEntity;
   
   public class E71001 extends MonsterEntity
   {
      
      public function E71001(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         this.canHurtSkillIds = [3030701,3030702];
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function isCanHurtBy(param1:SkillParam, param2:EntityBase, param3:EntityBase) : Boolean
      {
         if(this.canHurtSkillIds)
         {
            if(this.canHurtSkillIds.indexOf(param1.skillConfig.id) > -1)
            {
               return true;
            }
            return false;
         }
         return super.isCanHurtBy(param1,param2,param3);
      }
   }
}

