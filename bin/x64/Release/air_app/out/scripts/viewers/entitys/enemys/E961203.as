package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import flash.geom.Rectangle;
   import prefabs.scripts.MonsterEntity;
   import viewers.container.BattleMapBase;
   
   public class E961203 extends MonsterEntity
   {
      
      public function E961203(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function isCanHurtBy(param1:SkillParam, param2:EntityBase, param3:EntityBase) : Boolean
      {
         if(param2 && param2.gameObject)
         {
            if(param2.gameObject.tag == "pet" || param2.gameObject.tag == "fairy" || param2.gameObject.tag == "weaponSpirit")
            {
               return false;
            }
         }
         return super.isCanHurtBy(param1,param2,param3);
      }
      
      override public function onHurted(param1:EntityBase, param2:SkillParam, param3:AttackInfoVO) : void
      {
         var _loc4_:Object = null;
         _loc4_ = null;
         super.onHurted(param1,param2,param3);
         if(CurrentState != "skill1")
         {
            ToAttack("skill1");
            GameFrame.battleModelManager.levelInfo.monsterData ||= {};
            _loc4_ = GameFrame.battleModelManager.levelInfo.monsterData;
            _loc4_.lazuInSkill1 = true;
         }
         _loc4_ = GameFrame.battleModelManager.levelInfo.monsterData;
         if(_loc4_ && _loc4_.black)
         {
            if(BattleMapBase.Ins.contains(_loc4_.black))
            {
               BattleMapBase.Ins.removeChild(_loc4_.black);
            }
         }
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
      
      override public function GoToDie() : void
      {
         var _loc1_:Object = GameFrame.battleModelManager.levelInfo.monsterData;
         _loc1_.lazuInSkill1 = false;
         super.GoToDie();
      }
      
      override protected function onDeadFadeComplete(param1:*) : void
      {
         GameFrame.juggler.delayCall(this.zaoMonster2,5);
         super.onDeadFadeComplete(param1);
         super.onDeadPlayComplete();
      }
      
      private function zaoMonster2() : void
      {
         var _loc1_:SkillParam = new SkillParam();
         _loc1_.x = _loc1_.y = 0;
         _loc1_.type = 9;
         _loc1_.arrowNum = 1;
         _loc1_.shootFrame = 0;
         _loc1_.summonMonster = this.manConfig.id;
         _loc1_.summonCoord = new Rectangle(0,0,0,0);
         _loc1_.summonCoordType = 1;
         _loc1_.scaleX = 1;
         _loc1_.fixedDirection = this.GetDirection().x;
         GameFrame.scene.Summon2(_loc1_,this.GetPosition().clone(),2,this.GetDirection().x);
      }
   }
}

