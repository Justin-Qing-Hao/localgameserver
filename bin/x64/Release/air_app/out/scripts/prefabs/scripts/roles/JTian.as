package prefabs.scripts.roles
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.entitys.controls.skill.Skill5Control;
   import com.wdcgame.engine.entitys.controls.skill.SkillControl;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ScreenRangeConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import models.managers.BattleModelManager;
   import prefabs.scripts.ManEntity;
   
   public class JTian extends ManEntity
   {
      
      private var cdSkill:Object = {};
      
      private var hurtSkills:Array;
      
      private var attSkills:Array;
      
      private var passiveSkills:Array;
      
      public function JTian(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function AnimatorPlay(param1:String) : void
      {
         if(_animator.hasAnimation(param1) == false)
         {
            if(param1 == "runNormal")
            {
               param1 = "walk";
            }
            else
            {
               param1 = "idle";
            }
         }
         _animator.Play(param1);
      }
      
      override public function Awake() : void
      {
         var _loc3_:SkillConfigVO = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         super.Awake();
         this.OnNextScreen();
         this.attSkills = [];
         this.hurtSkills = [];
         var _loc1_:Array = this.userVo.otherData.skills || [];
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc3_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc1_[_loc4_],true);
            if(_loc3_.custom && _loc3_.custom.att)
            {
               this.attSkills.push(_loc3_);
            }
            else if(_loc3_.custom && _loc3_.custom.hurt)
            {
               this.hurtSkills.push(_loc3_);
            }
            _loc4_++;
         }
         this.passiveSkills = [];
         var _loc2_:Array = this.userVo.otherData.passiveSkills || [];
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc3_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc2_[_loc5_],true);
            this.passiveSkills[_loc5_] = _loc3_;
            _loc5_++;
         }
         this.releasePassiveSKill("awake");
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         this.releasePassiveSKill("lessthanHP");
      }
      
      private function releasePassiveSKill(param1:String) : void
      {
         var _loc8_:int = 0;
         var _loc5_:SkillConfigVO = null;
         var _loc6_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:Array = null;
         var _loc7_:int = 0;
         var _loc2_:Number = NaN;
         _loc8_ = 0;
         while(_loc8_ < this.passiveSkills.length)
         {
            _loc5_ = this.passiveSkills[_loc8_];
            if(_loc5_.custom)
            {
               _loc6_ = 0;
               while(_loc6_ < _loc5_.custom.length)
               {
                  _loc4_ = _loc5_.custom[_loc6_];
                  if(_loc4_.type == param1)
                  {
                     if(param1 == "lessthanHP")
                     {
                        if(this.userVo.hp / this.userVo.hpMax > _loc4_.lessthanHPRatio)
                        {
                           break;
                        }
                     }
                     _loc3_ = _loc4_.releaseBuffs || [];
                     _loc7_ = 0;
                     while(_loc7_ < _loc3_.length)
                     {
                        _loc2_ = Number(_loc3_[_loc7_]);
                        BuffManager.getIns().createBuffs(_loc2_,this,null);
                        _loc7_++;
                     }
                  }
                  _loc6_++;
               }
            }
            _loc8_++;
         }
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         var _loc4_:int = 0;
         super.onAttacked(param1,param2,param3);
         _loc4_ = 0;
         while(_loc4_ < this.attSkills.length)
         {
            this.triggerSkill(this.attSkills[_loc4_],"att");
            _loc4_++;
         }
         this.releasePassiveSKill("att");
      }
      
      override public function onHurted(param1:EntityBase, param2:SkillParam, param3:AttackInfoVO) : void
      {
         var _loc4_:int = 0;
         super.onHurted(param1,param2,param3);
         _loc4_ = 0;
         while(_loc4_ < this.hurtSkills.length)
         {
            this.triggerSkill(this.hurtSkills[_loc4_],"hurt");
            _loc4_++;
         }
      }
      
      public function OnNextScreen() : void
      {
         var _loc1_:ScreenRangeConfigVO = BattleModelManager.getIns().levelInfo.Config.screenStart[BattleModelManager.getIns().levelInfo.nowScreen - 1];
         this.gameObject.screenRangeConfigVo = _loc1_;
      }
      
      private function triggerSkill(param1:SkillConfigVO, param2:String) : void
      {
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         if(param1.custom && param1.custom[param2])
         {
            _loc4_ = Number(this.cdSkill[param1.id] || 0);
            if(_loc4_ > 0)
            {
               _loc4_ = GameFrame.time - _loc4_;
               if(_loc4_ < param1.custom[param2].cd)
               {
                  return;
               }
            }
            _loc3_ = GameFrame.battleModelManager.getRandom("");
            if(_loc3_ <= param1.custom[param2].random)
            {
               this.cdSkill[param1.id] = GameFrame.time;
               this.RelaseSkill(param1,this.GetPosition(),this.GetDirection());
            }
         }
      }
      
      private function ToSkillPassive() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc1_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
      }
      
      override public function getFixedAdditional(param1:SkillParam) : Number
      {
         var _loc6_:int = 0;
         var _loc4_:SkillConfigVO = null;
         var _loc2_:Object = null;
         var _loc5_:int = 0;
         var _loc3_:Number = 0;
         _loc6_ = 0;
         while(_loc6_ < passiveSkills.length)
         {
            _loc4_ = passiveSkills[_loc6_];
            _loc2_ = _loc4_.custom || [];
            _loc5_ = 0;
            while(_loc5_ < _loc2_.length)
            {
               if(_loc2_.type == "lessthanHP")
               {
                  if(this.userVo.hp / this.userVo.hpMax < _loc2_.lessthanHPRatio)
                  {
                     _loc3_ += _loc2_.dmgAddPer;
                  }
               }
               _loc5_++;
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      override public function breakAction(param1:Object, param2:SkillConfigVO, param3:String) : void
      {
         var _loc4_:Vector.<SkillEntity> = undefined;
         var _loc6_:int = 0;
         var _loc7_:GameObject = null;
         var _loc5_:SkillControl = null;
         if(!param2 && !param3)
         {
            _loc4_ = SkillEntity.getByParents(this);
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               _loc7_ = _loc4_[_loc6_].ga;
               if(_loc7_)
               {
                  _loc5_ = _loc7_.getComponent(SkillControl) as Skill5Control;
                  if(_loc5_)
                  {
                     _loc5_.ToTimeUp();
                     _loc7_.advanceTime(0);
                  }
               }
               _loc6_++;
            }
            _loc4_.length = 0;
         }
         super.breakAction(param1,param2,param3);
      }
   }
}

