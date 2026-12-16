package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.engine.phys.HBRigidBody;
   import com.wdcgame.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import prefabs.scripts.MonsterEntity;
   
   public class E170901 extends MonsterEntity
   {
      
      private var _attacked:Boolean;
      
      private var oldCollisionGroup:int;
      
      private var _currChars:Vector.<CharEntity> = new Vector.<CharEntity>();
      
      public function E170901(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         E170501;
         super.Awake();
         DragonBoneAnimator(this._animator).armature.addEventListener("animationFrameEvent",aniFrameEvent);
         oldCollisionGroup = this.userVo.campId;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
      }
      
      protected function aniFrameEvent(param1:FrameEvent) : void
      {
         if(param1.frameLabel == "skill1_end")
         {
            if(this._attacked)
            {
               DragonBoneAnimator(this._animator).Play("skill1_1");
            }
            else
            {
               DragonBoneAnimator(this._animator).Play("skill1_2");
            }
         }
         else if(param1.frameLabel == "skill1_1_end")
         {
            DragonBoneAnimator(this._animator).Play("skill1_2");
            this.open();
         }
         else if(param1.frameLabel == "skill1_2_end")
         {
            this._attacked = false;
            this.ToIdle();
            this.wudiObjec.length = 0;
         }
      }
      
      override public function onHurted(param1:EntityBase, param2:SkillParam, param3:AttackInfoVO) : void
      {
         super.onHurted(param1,param2,param3);
         if(param2)
         {
            if(CurrentState.indexOf("idle") > -1)
            {
               this.ToAttack("skill1");
               this.wudiObjec.push(1);
            }
            else if(this._animator.currentAnimationName == "skill1_1")
            {
               DragonBoneAnimator(this._animator).Play("skill1_2");
               this.open();
            }
         }
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         super.onAttacked(param1,param2,param3);
         if(CurrentState == "skill1")
         {
            this._attacked = true;
            close(param2 as CharEntity);
         }
      }
      
      private function close(param1:CharEntity) : void
      {
         var _loc7_:int = 0;
         _currChars.push(param1);
         param1.canManual = false;
         var _loc3_:int = 0;
         var _loc6_:Object = this.manConfig.custom;
         if(_loc6_ && _loc6_.hasOwnProperty("batiBuffId"))
         {
            _loc3_ = int(_loc6_.batiBuffId);
         }
         if(_loc3_ > 0)
         {
            BuffManager.getIns().createBuffs(_loc3_,this,param1);
         }
         var _loc5_:int = int(_loc6_.offsetX || 100);
         var _loc4_:int = int(_loc6_.offsetY || -100);
         var _loc2_:Vector2D = this.GetPosition().clone();
         _loc2_.x += this.GetDirection().x * _loc5_;
         _loc2_.y += _loc4_;
         _loc7_ = 0;
         while(_loc7_ < _currChars.length)
         {
            _currChars[_loc7_].gameObject.setPosition(_loc2_);
            _currChars[_loc7_].body.enableGrav(false);
            _currChars[_loc7_].body.allowMove(false);
            _loc7_++;
         }
      }
      
      private function open() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < _currChars.length)
         {
            this._currChars[_loc3_].canManual = true;
            if(_currChars[_loc3_].body)
            {
               _currChars[_loc3_].body.enableGrav(true);
               _currChars[_loc3_].body.allowMove(true);
            }
            _loc1_ = 0;
            _loc2_ = this.manConfig.custom;
            if(_loc2_ && _loc2_.hasOwnProperty("batiBuffId"))
            {
               _loc1_ = int(_loc2_.batiBuffId);
            }
            if(_loc1_ > 0)
            {
               BuffManager.getIns().removeEntityBuffByBuffId(this._currChars[_loc3_],[_loc1_]);
            }
            _currChars[_loc3_].OnStiffComplete();
            _loc3_++;
         }
         this._currChars.length = 0;
      }
      
      private function changeCollision(param1:int) : void
      {
         var _loc2_:HBRigidBody = this.gameObject.getComponent(HBRigidBody) as HBRigidBody;
         if(param1 == 2)
         {
            _loc2_.collisionGroup = 1048576;
            _loc2_.addCollisionMask(CollisionGroup.SKILL_ROLE);
            _loc2_.addCollisionMask(CollisionGroup.SKILL_3);
            _loc2_.setSensor(true,1048576,_loc2_.collisionMask);
         }
         else if(param1 == 1)
         {
            _loc2_.collisionGroup = 2;
            _loc2_.addCollisionMask(CollisionGroup.SKILL_MONSTER);
            _loc2_.addCollisionMask(4194304);
            _loc2_.setSensor(true,_loc2_.collisionGroup,_loc2_.collisionMask);
         }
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
      
      override public function GoToDie() : void
      {
         if(this._currChars && this._currChars.length > 0)
         {
            this.open();
         }
         super.GoToDie();
      }
   }
}

