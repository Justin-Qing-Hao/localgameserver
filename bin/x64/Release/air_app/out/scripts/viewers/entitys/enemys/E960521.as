package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Vector2D;
   import dragonBones.Bone;
   import nape.phys.Material;
   import prefabs.scripts.MonsterEntity;
   
   public class E960521 extends MonsterEntity
   {
      
      private var wall:RigidBody;
      
      private var custom:Object;
      
      private var _time:Number = 0;
      
      private var _time2:Number = 0;
      
      private var skillTime:Array;
      
      private var skillEffName:Array;
      
      private var maxPosX:int;
      
      private var _addY:Number;
      
      private var regainTime:Array;
      
      private var regainskillEffName:Array;
      
      private var walkSpeed:int;
      
      public function E960521(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.custom = {
            "skillEffName":["s1","s2","s3","s4"],
            "maxPos":[400,1100],
            "skillTime":[2,4,6,8,50,55,60,65],
            "skillTime2":[2,4,6,8,50,55,60,65],
            "regainTime":[5,10,15,20,50,55,60,65],
            "regainTime2":[5,10,15,20,50,55,60,65]
         };
         if(this.manConfig.custom)
         {
            this.custom = this.manConfig.custom;
         }
         this.maxPosX = 0;
         if(this.GetDirection().x == 1)
         {
            this.maxPosX = this.custom.maxPos[0];
         }
         else
         {
            this.maxPosX = this.custom.maxPos[1];
         }
         this.walkSpeed = this.manConfig.walkSpeed;
         this.reSkill();
         wall = new RigidBody("kc",this.body.position.clone());
         this.wall.addBoxCollider(0,-manConfig.bodyRec.height / 2,manConfig.bodyRec.width,manConfig.bodyRec.height);
         var _loc1_:Material = Material.ice();
         _loc1_.elasticity = 0;
         _loc1_.dynamicFriction = 0;
         _loc1_.rollingFriction = 0;
         _loc1_.staticFriction = 0;
         this.wall.material = _loc1_;
         wall.allowRotation = false;
         if(this.gameObject.campId == 2)
         {
            wall.collisionGroup = 256;
            wall.addCollisionMask(2);
            wall.addCollisionMask(4194304);
            wall.addCollisionMask(CollisionGroup.SKILL_ROLE);
            wall.addCollisionMask(CollisionGroup.SKILL_3);
         }
         this.gameObject.addComponent(wall);
      }
      
      private function reSkill() : void
      {
         this.skillTime = this.custom.skillTime.concat();
         this.regainTime = this.custom.regainTime.concat();
         if(this.GetDirection().x != 1)
         {
            this.skillTime = this.custom.skillTime2.concat();
            this.regainTime = this.custom.regainTime2.concat();
         }
         this.skillEffName = this.custom.skillEffName.concat();
         this.regainskillEffName = this.custom.skillEffName.concat();
         this._time = this._time2 = 0;
      }
      
      override protected function calVelocity() : void
      {
         super.calVelocity();
      }
      
      override protected function resetVel(param1:Vector2D) : void
      {
         var _loc2_:Vector2D = null;
         _loc2_ = null;
         param1.x += this.walkSpeed * this.GetDirection().x;
         if(this.GetDirection().x == 1 && this.GetPosition().x > this.maxPosX)
         {
            param1.x -= this.walkSpeed;
            _loc2_ = this.GetPosition();
            _loc2_.x = this.maxPosX;
            this.gameObject.setPosition(_loc2_);
            param1.x = 0;
         }
         if(this.GetDirection().x == -1 && this.GetPosition().x < this.maxPosX)
         {
            param1.x += this.walkSpeed;
            _loc2_ = this.GetPosition();
            _loc2_.x = this.maxPosX;
            this.gameObject.setPosition(_loc2_);
            param1.x = 0;
         }
         super.resetVel(param1);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc3_:String = null;
         var _loc5_:Bone = null;
         var _loc2_:SkillConfigVO = null;
         _loc4_ = NaN;
         _loc3_ = null;
         _loc5_ = null;
         super.doInAdvance(param1);
         if(this.isDie || this.deleted)
         {
            return;
         }
         if(this.wall)
         {
            this.wall.Velocity = this.body.Velocity;
         }
         this._time += param1;
         if(this.skillTime.length > 0 && this._time >= this.skillTime[0])
         {
            _loc4_ = this.skillTime.shift();
            if(this.skillEffName.length == 0)
            {
               this.skillEffName = this.custom.skillEffName.concat();
            }
            if(this.skillEffName.length > 0)
            {
               _loc3_ = this.skillEffName.shift();
               _loc5_ = DragonBoneAnimator(this._animator).armature.getBone(_loc3_);
               _loc5_.visible = false;
               _loc2_ = this.getSkillConfigVo("skill1");
               this._addY = _loc5_.display.y;
               this.ToAttack("skill1");
            }
         }
         this._time2 += param1;
         if(this.regainTime.length > 0 && this._time2 >= this.regainTime[0])
         {
            _loc4_ = this.regainTime.shift();
            if(this.regainskillEffName.length == 0)
            {
               this.regainskillEffName = this.custom.skillEffName.concat();
            }
            if(this.regainskillEffName.length > 0)
            {
               _loc3_ = this.regainskillEffName.shift();
               _loc5_ = DragonBoneAnimator(this._animator).armature.getBone(_loc3_);
               _loc5_.visible = true;
            }
         }
      }
      
      override public function onDamage(param1:Number) : void
      {
         if(this.isBati())
         {
            this.userVo.totalHurtDamage += param1;
            ApplicationFacade.getInstance().sendNotification("nfEntityHurt",{
               "hurtMan":this.userVo,
               "damage":param1
            });
            return;
         }
         super.onDamage(param1);
      }
      
      override public function releaseSkillParam(param1:SkillParam, param2:Vector2D, param3:Vector2D) : void
      {
         param1.y = this._addY;
         super.releaseSkillParam(param1,param2,param3);
      }
      
      override public function TargetMove(param1:SkillParam, param2:int, param3:int) : void
      {
         param3 = 0;
         super.TargetMove(param1,param2,param3);
      }
   }
}

