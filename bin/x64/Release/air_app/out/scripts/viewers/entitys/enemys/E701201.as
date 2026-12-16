package viewers.entitys.enemys
{
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.controls.skill.Skill5Control;
   import com.wdcgame.engine.entitys.controls.skill.SkillControl;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.utils.SimpleTextLog;
   import prefabs.scripts.MonsterEntity;
   
   public class E701201 extends MonsterEntity
   {
      
      private var customSkill:Array;
      
      private var _per:int = 50;
      
      private var _checkGround:Boolean;
      
      public function E701201(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         var _loc2_:int = 0;
         var _loc1_:String = null;
         super.Awake();
         customSkill = this.userVo.configVo.custom.skills;
         _loc2_ = 0;
         while(_loc2_ < customSkill.length)
         {
            _loc1_ = customSkill[_loc2_].name;
            customSkill[_loc2_].oldSkillId = this.manConfig.skills[_loc1_].id;
            _loc2_++;
         }
      }
      
      override protected function getSkillConfigVo(param1:String) : SkillConfigVO
      {
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:SkillConfigVO = null;
         var _loc2_:SkillConfigVO = super.getSkillConfigVo(param1);
         if(customSkill)
         {
            SimpleTextLog.getIns().log2("温度=",_per);
            _loc5_ = 0;
            while(_loc5_ < customSkill.length)
            {
               _loc4_ = customSkill[_loc5_];
               if(_loc4_.name == param1)
               {
                  if(_loc4_.conLE > _per)
                  {
                     _loc3_ = _loc4_.skc;
                     if(!_loc3_)
                     {
                        _loc3_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc4_.skillId);
                        _loc4_.skc = _loc3_;
                     }
                     _loc2_ = _loc3_;
                     if(!SimpleTextLog.Close)
                     {
                        SimpleTextLog.getIns().log2("新的技能",JSON.stringify(_loc4_));
                     }
                  }
                  break;
               }
               _loc5_++;
            }
         }
         return _loc2_;
      }
      
      public function setProgress(param1:int) : void
      {
         this._per = param1;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(CurrentState == "skill3" && !_checkGround)
         {
            if(getCurrentAnimationTime() >= 4.1958 && _onGround)
            {
               this.breakAction();
               _checkGround = true;
            }
         }
      }
      
      private function breakAction() : void
      {
         var _loc3_:int = 0;
         var _loc4_:GameObject = null;
         var _loc2_:SkillControl = null;
         var _loc1_:Vector.<SkillEntity> = SkillEntity.getByParents(this);
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc4_ = _loc1_[_loc3_].ga;
            if(_loc4_)
            {
               _loc2_ = _loc4_.getComponent(SkillControl) as Skill5Control;
               if(_loc2_)
               {
                  _loc2_.ToTimeUp();
                  _loc4_.advanceTime(0);
               }
            }
            _loc3_++;
         }
         _loc1_.length = 0;
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         super.ToAttack(param1,param2);
         if(CurrentState == "skill3")
         {
            _checkGround = false;
         }
      }
      
      override public function OnDestroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Object = null;
         super.OnDestroy();
         if(customSkill)
         {
            SimpleTextLog.getIns().log2("温度=",_per);
            _loc2_ = 0;
            while(_loc2_ < customSkill.length)
            {
               _loc1_ = customSkill[_loc2_];
               delete _loc1_.sk2;
               _loc2_++;
            }
            customSkill.length = 0;
         }
         customSkill = null;
      }
   }
}

