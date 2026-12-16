package viewers.entitys.enemys
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.AIControl;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import dragonBones.Bone;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.vo.UserVO;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.roles.MoYuanEntity;
   
   public class E1700101 extends ManEntity
   {
      
      private var _skill5:Boolean;
      
      private var _hasReleaseSkill:Boolean;
      
      private var _lastSkill5Buff:Array;
      
      public function E1700101(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         manConfig.runSpeed = 300;
         this._runSpeed = manConfig.runSpeed;
         super.Awake();
         ToPlayIdle();
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc5_:String = null;
         var _loc3_:String = null;
         var _loc4_:SkillConfigVO = null;
         if(_skill5)
         {
            _loc5_ = getRealSkillAc(param1);
            if(_loc5_ == "skill5")
            {
               _loc4_ = getSkillConfigVo(param1);
               removeSKill5(_loc4_);
               return;
            }
         }
         if(isInAttacking)
         {
            _loc3_ = getRealSkillAc(param1);
            if(CurrentState == "skill4" && _loc3_ == "skill4")
            {
               _loc4_ = getSkillConfigVo(param1).subs[0];
               _loc3_ = "skill4_1";
               toAttack(_loc3_,_loc4_);
               return;
            }
            if(CurrentState == "skill10" && _loc3_ == "skill10")
            {
               if(_animator && _animator.currentFrame >= 13 && _animator.currentFrame <= 24)
               {
                  _loc4_ = getSkillConfigVo(param1).subs[0];
                  _loc3_ = "skill10_1";
                  toAttack(_loc3_,_loc4_);
                  return;
               }
            }
            else if(CurrentState == "skill12" && _loc3_ == "skill12")
            {
               if(_animator && _animator.currentFrame >= 39 && _animator.currentFrame <= 50)
               {
                  _loc4_ = getSkillConfigVo(param1).subs[0];
                  _loc3_ = "skill12_1";
                  toAttack(_loc3_,_loc4_);
                  return;
               }
            }
            if(this.userVo.isTransforming)
            {
               if(CurrentState == "skill3" && _loc3_ == "skill3")
               {
                  if(_animator && _animator.currentFrame >= 4 && _animator.currentFrame <= 17)
                  {
                     _loc4_ = getSkillConfigVo(param1).subs[0];
                     _loc3_ = "skill3_1";
                     toAttack(_loc3_,_loc4_);
                     return;
                  }
               }
            }
         }
         super.ToAttack(param1,param2);
      }
      
      private function removeSKill5(param1:SkillConfigVO) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Vector.<BuffVO> = undefined;
         var _loc4_:int = 0;
         if(_lastSkill5Buff)
         {
            _loc2_ = _lastSkill5Buff;
         }
         else
         {
            _loc2_ = param1.getMybuff();
         }
         var _loc5_:int = 0;
         if(_loc2_)
         {
            _loc3_ = BuffManager.getIns().getEntityBuffs(this);
            _loc5_ = 0;
            while(_loc5_ < _loc2_.length)
            {
               _loc4_ = 0;
               while(_loc4_ < _loc3_.length)
               {
                  if(_loc2_[_loc5_] == _loc3_[_loc4_].config.id)
                  {
                     BuffManager.getIns().delBuff(_loc3_[_loc4_]);
                     _loc3_.splice(_loc4_,1);
                     break;
                  }
                  _loc4_++;
               }
               _loc5_++;
            }
         }
         _skill5 = false;
         _lastSkill5Buff = null;
         param1.inUsing = false;
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc8_:int = 0;
         var _loc7_:GameObject = null;
         var _loc5_:E1700101 = null;
         var _loc6_:MoYuanEntity = null;
         var _loc4_:SkillConfigVO = null;
         super.toAttack(param1,param2);
         if(CurrentState == "skill5")
         {
            _skill5 = true;
         }
         var _loc3_:Boolean = false;
         _loc8_ = 0;
         while(_loc8_ < this.gameObject.childrensGameObject.length)
         {
            _loc7_ = this.gameObject.childrensGameObject[_loc8_];
            _loc5_ = _loc7_.getComponent(E1700101) as E1700101;
            if(_loc5_ && _loc5_.isDie == false)
            {
               if(param1 == "skill4_1")
               {
                  _loc5_.hasReleaseSkill = false;
               }
               if(_loc5_.hasReleaseSkill == false)
               {
                  param2 = _loc5_.getSkillConfigVoByAnimationName(param1);
                  if(!param2 && param1 == "skill12")
                  {
                     param2 = _loc5_.getSkillConfigVoByAnimationName("skill12_2");
                     param1 = "skill12_2";
                  }
                  if(param2)
                  {
                     if(_loc3_)
                     {
                        _loc5_.userVo.addXpUservoRatio = 0;
                     }
                     _loc5_.toAttack(param1,param2);
                     _loc5_.hasReleaseSkill = true;
                     _loc3_ = true;
                  }
               }
            }
            _loc6_ = _loc7_.getComponent(MoYuanEntity) as MoYuanEntity;
            if(_loc6_ && param1 != "skillXp" && param1 != "skillXp1" && param1 != "skillXp2")
            {
               _loc4_ = _loc6_.getSkillConfigVoByAnimationName(param1);
               if(_loc4_)
               {
                  _loc6_.toAttack(param1,_loc4_);
               }
               else
               {
                  SimpleTextLog.getIns().log("找不到技能=" + param1);
               }
            }
            _loc8_++;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:SkillConfigVO = null;
         super.doInAdvance(param1);
         if(this.userVo.mp <= 0 && _skill5)
         {
            _loc2_ = getSkillByAc("skill5");
            removeSKill5(_loc2_);
         }
         if(GameData.isDevelopLocal && !this.summonSkill)
         {
            ApplicationFacade.getInstance().sendNotification("NF_WK_FS",this.gameObject.childrensGameObject.length);
         }
      }
      
      override protected function updateKeyDir() : void
      {
         super.updateKeyDir();
         if(CurrentState == "skill4_1")
         {
            if(_keyDir.x != this.GetDirection().x)
            {
               _keyDir.x = 0;
            }
         }
      }
      
      override protected function canWalkByState() : Boolean
      {
         var _loc1_:Boolean = super.canWalkByState();
         if(_loc1_)
         {
            if(CurrentState == "skill4_1")
            {
               if(_animator.CurrentTime >= 0.3)
               {
                  _loc1_ = false;
               }
            }
         }
         if(CurrentState == "skill12")
         {
            if(_animator.CurrentTime >= 0.4 && _animator.CurrentTime < 1.1333333333333333)
            {
               _loc1_ = true;
            }
            else
            {
               _loc1_ = false;
            }
         }
         return _loc1_;
      }
      
      override public function onRaySkill(param1:Object, param2:Object) : void
      {
         super.onRaySkill(param1,param2);
         var _loc3_:Bone = DragonBoneAnimator(this._animator).armature.getBone("mz_头2");
         if(_loc3_)
         {
            _loc3_.node.set_rotation(param2.rotation);
            if(param2.direction.x == -1)
            {
               _loc3_.node.set_rotation(3.141592653589793 - param2.rotation);
            }
            _loc3_.invalidUpdate();
         }
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         var _loc3_:Vector2D = null;
         var _loc2_:Vector2D = null;
         super.OnSummon(param1);
         if(param1 && param1.tag != "player1")
         {
            return;
         }
         if(_keyDir.x != 0)
         {
            _loc3_ = this.GetPosition().clone();
            _loc2_ = param1.Position.clone();
            this.gameObject.setPosition(_loc2_);
            param1.setPosition(_loc3_);
         }
      }
      
      override public function onRaySkillDestroy(param1:Object) : void
      {
         super.onRaySkillDestroy(param1);
         var _loc2_:Bone = DragonBoneAnimator(this._animator).armature.getBone("mz_头2");
         if(_loc2_)
         {
            _loc2_.node.set_rotation(0);
            _loc2_.invalidUpdate();
         }
      }
      
      override public function onDamage(param1:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc3_:SkillConfigVO = null;
         super.onDamage(param1);
         var _loc6_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(this.manConfig.id == 1700111 || this.manConfig.id == 1700113)
         {
            _loc4_ = -param1 * 5 / this.userVo.allhpMax;
            _loc5_ = BattleModelManager.getIns().getRandom("WK.onDamage");
            if(_loc5_ < _loc4_)
            {
               _loc3_ = getSkillConfigVoByAnimationName("skill7");
               for each(var _loc2_:TakeSkillParam in this.userVo.takeSkills)
               {
                  if(_loc2_.skid == _loc3_.id)
                  {
                     RelaseSkill(_loc3_,this.GetPosition().clone(),this.GetDirection().clone());
                     break;
                  }
               }
            }
         }
      }
      
      override public function GetIsTransforming() : Boolean
      {
         return this.userVo.isTransforming;
      }
      
      override protected function ReleaseMyBuff(param1:SkillConfigVO) : void
      {
         super.ReleaseMyBuff(param1);
         var _loc2_:Array = param1.getMybuff();
         param1.name;
         if(_loc2_)
         {
            if(param1.actionName == "skill5")
            {
               _lastSkill5Buff = _loc2_.concat();
            }
         }
      }
      
      override protected function TransformingBack() : void
      {
         super.TransformingBack();
         var _loc2_:AIControl = this.gameObject.getComponent(AIControl) as AIControl;
         if(_loc2_)
         {
            _loc2_.ClearEventListenerFunc();
            _loc2_.Destroy();
            _loc2_.ClearCurrentAI();
         }
         var _loc1_:int = this.userVo.configVo.aiId;
         if(_loc1_ > 0)
         {
            gameObject.addComponent(new AIControl(_loc1_,0,manConfig.aiRefreshRate));
         }
         _loc2_ = this.gameObject.getComponent(AIControl) as AIControl;
         if(_loc2_)
         {
            _loc2_.Awake();
            trace("aic.getHatredEntity()",_loc2_.getHatredEntity());
         }
         this.ToIdle();
      }
      
      override public function Transforming(param1:Object, param2:Object, param3:int, param4:UserVO = null) : void
      {
         var _loc10_:int = 0;
         var _loc9_:GameObject = null;
         var _loc6_:E1700101 = null;
         var _loc8_:MoYuanEntity = null;
         super.Transforming(param1,param2,param3,param4);
         _loc10_ = 0;
         while(_loc10_ < this.gameObject.childrensGameObject.length)
         {
            _loc9_ = this.gameObject.childrensGameObject[_loc10_];
            _loc6_ = _loc9_.getComponent(E1700101) as E1700101;
            _loc8_ = _loc9_.getComponent(MoYuanEntity) as MoYuanEntity;
            if(_loc8_)
            {
               _loc8_.Close();
            }
            _loc10_++;
         }
         var _loc7_:AIControl = this.gameObject.getComponent(AIControl) as AIControl;
         if(_loc7_)
         {
            _loc7_.ClearEventListenerFunc();
            _loc7_.Destroy();
            _loc7_.ClearCurrentAI();
         }
         var _loc5_:int = param4.configVo.aiId;
         if(_loc5_ > 0)
         {
            gameObject.addComponent(new AIControl(_loc5_,0,manConfig.aiRefreshRate));
         }
         _loc7_ = this.gameObject.getComponent(AIControl) as AIControl;
         if(_loc7_)
         {
            _loc7_.Awake();
         }
      }
   }
}

