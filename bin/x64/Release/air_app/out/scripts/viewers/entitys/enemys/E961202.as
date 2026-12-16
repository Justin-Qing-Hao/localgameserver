package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E961202 extends MonsterEntity
   {
      
      public function E961202(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         ToAttack("skill1");
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         super.doInAdvance(param1);
         if(CurrentState == "skill1")
         {
            _loc2_ = (1 - this.userVo.hp / this.userVo.allhpMax) * DragonBoneAnimator(this._animator).TotalTime;
            DragonBoneAnimator(this._animator).armature.animation.gotoAndStop("skill1",_loc2_);
            this.showHpBar();
         }
      }
   }
}

