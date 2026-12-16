package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.phys.RigidBody;
   import dragonBones.Bone;
   import flash.geom.ColorTransform;
   import prefabs.scripts.MonsterEntity;
   
   public class E232601 extends MonsterEntity
   {
      
      private var _skill51:int;
      
      public function E232601(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doIn1Second() : void
      {
         var _loc1_:GameObject = null;
         var _loc4_:int = 0;
         var _loc2_:Vector.<GameObject> = undefined;
         var _loc3_:int = 0;
         super.doIn1Second();
         try
         {
            _loc4_ = 0;
            while(_loc4_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc1_ = GameFrame.battleModelManager.getEntityByUservoUId(GameFrame.battleModelManager.levelInfo.users[_loc4_].userId);
               if(_loc1_ && _loc1_.campId != this.gameObject.campId)
               {
                  GameFrame.battleModelManager.addHatredEntity(gameObject,_loc1_,_loc4_ + 1);
               }
               _loc4_++;
            }
            _loc2_ = GameFrame.battleModelManager.getCamp1();
            if(_loc2_ && _loc2_.length > 0)
            {
               _loc3_ = 0;
               while(_loc3_ < _loc2_.length)
               {
                  _loc1_ = _loc2_[_loc3_];
                  if(_loc1_ && _loc1_.campId != this.gameObject.campId)
                  {
                     GameFrame.battleModelManager.addHatredEntity(gameObject,_loc1_,_loc4_ + 1);
                  }
                  _loc3_++;
               }
            }
         }
         catch(error:Error)
         {
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this.CurrentState == "skill4" && this._animator && this._animator.currentFrame >= 64)
         {
            if(this.GetOnGround)
            {
               this.ClearCurrentAI();
               this.ToIdle();
               this.ToAttack("attack4");
            }
         }
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         super.ToAttack(param1,param2);
         if(CurrentState == "skill5" || CurrentState == "protect")
         {
            _skill51 = 0;
         }
      }
      
      override public function onHurted(param1:EntityBase, param2:SkillParam, param3:AttackInfoVO) : void
      {
         var _loc9_:SkillConfigVO = null;
         var _loc6_:Object = null;
         var _loc4_:Array = null;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:SkillConfigVO = null;
         super.onHurted(param1,param2,param3);
         if(param2 && param2.skillConfig.owner == "weaponSpirit")
         {
            return;
         }
         if(CurrentState == "skill5" || CurrentState == "protect")
         {
            _loc9_ = getSkillByAc("skill5");
            _loc6_ = _loc9_.custom;
            if(_loc6_)
            {
               _loc4_ = _loc6_.frame;
               _loc8_ = int(_loc6_.skillId);
               _loc5_ = int(_loc6_.max || -1);
               _loc7_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc8_);
               if(_animator.currentFrame > _loc4_[0] && _animator.currentFrame < _loc4_[1])
               {
                  if(_loc5_ > 0 && _skill51 >= _loc5_)
                  {
                     return;
                  }
                  RelaseSkill(_loc7_,this.GetPosition().clone(),this.GetDirection().clone());
                  _skill51 = _skill51 + 1;
               }
            }
         }
      }
      
      override public function OnCreateSkill(param1:GameObject, param2:RigidBody, param3:SkillParam) : void
      {
         var _loc6_:DragonBoneAnimator = null;
         var _loc5_:Bone = null;
         var _loc4_:ColorTransform = null;
         super.OnCreateSkill(param1,param2,param3);
         if(param3.shootAssetLink == "skill3_3" || param3.shootAssetLink == "skill3_4")
         {
            _loc6_ = param1.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
            if(_loc6_)
            {
               _loc5_ = _loc6_.armature.getBone("bianse");
               if(_loc5_)
               {
                  _loc4_ = _loc5_.display.transform.colorTransform;
                  _loc4_.redMultiplier = _loc4_.greenMultiplier = _loc4_.blueMultiplier = 0;
                  _loc4_.alphaMultiplier = 1;
                  _loc4_.redOffset = _loc4_.greenOffset = _loc4_.blueOffset = _loc4_.alphaOffset = 0;
                  _loc5_.display.transform.colorTransform = _loc4_;
               }
            }
         }
      }
   }
}

