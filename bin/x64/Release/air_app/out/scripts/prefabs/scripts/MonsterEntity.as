package prefabs.scripts
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.TakeSkillParam;
   import models.vo.UserVO;
   import prefabs.controls.DamageControl;
   import prefabs.scripts.roles.Ts;
   
   public class MonsterEntity extends ManEntity
   {
      
      public function MonsterEntity(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function getDamageControl(param1:SkillParam) : Class
      {
         var _loc2_:Class = super.getDamageControl(param1);
         if(!_loc2_)
         {
            return _loc2_;
         }
         return DamageControl;
      }
      
      override protected function testFashion() : void
      {
      }
      
      override public function getFixedAdditional(param1:SkillParam) : Number
      {
         var _loc2_:GameObject = null;
         var _loc4_:Ts = null;
         var _loc3_:TakeSkillParam = null;
         if(this.summonSkill)
         {
            _loc2_ = this.gameObject.parentGameObject;
            if(_loc2_)
            {
               _loc4_ = _loc2_.getComponent(ManEntity) as Ts;
               if(_loc4_)
               {
                  _loc3_ = UserVO(_loc4_.userVo).getTakeSkillByAc(ActionState.SkillPassive);
                  if(_loc3_ && _loc3_.skid == 1302210)
                  {
                     return 0.15;
                  }
               }
            }
         }
         return super.getFixedAdditional(param1);
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         if(this.gameObject.monsterBirthVo && this.gameObject.monsterBirthVo.destroyAfterDead)
         {
            ManResourceManager.getIns().Dispose(this.manRes);
         }
      }
   }
}

