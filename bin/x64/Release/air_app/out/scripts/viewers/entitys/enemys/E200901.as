package viewers.entitys.enemys
{
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E200901 extends MonsterEntity
   {
      
      public function E200901(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function GoToDie() : void
      {
         var _loc2_:int = 0;
         super.GoToDie();
         var _loc1_:Vector.<SkillEntity> = SkillEntity.getByParents(this) || new Vector.<SkillEntity>();
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            SkillEntity.Del(_loc1_[_loc2_]);
            if(_loc1_[_loc2_].ga)
            {
               _loc1_[_loc2_].ga.FlagDelete();
            }
            _loc2_++;
         }
      }
   }
}

