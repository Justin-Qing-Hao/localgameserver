package com.wdcgame.engine.entitys.controls.skill
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Vector2D;
   
   public class Skill17Control extends SkillControl
   {
      
      private var g2:GameObject;
      
      public function Skill17Control(param1:CharEntity, param2:String, param3:SkillParam, param4:ManResourceVO, param5:Vector2D, param6:Vector2D, param7:int)
      {
         super(param1,param2,param3,param4,param5,param6,param7);
      }
      
      override public function Awake() : void
      {
         var _loc2_:RigidBody = null;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:Skill17CatchSkill = null;
         super.Awake();
         if(this.skill.parentCanCatch)
         {
            _loc2_ = new RigidBody("kc",this.gameObject.Position.clone());
            _loc2_.addCircleCollider(10,0,0);
            g2 = new GameObject();
            g2.addComponent(_loc2_);
            g2.start();
            _loc3_ = CollisionGroup.SKILL_MONSTER;
            _loc1_ = 2;
            if(this.gameObject.campId == 2)
            {
               _loc3_ = CollisionGroup.SKILL_ROLE;
               _loc1_ = 128;
            }
            _loc2_.collisionGroup = 0;
            _loc2_.setSensor(true,_loc3_,_loc1_);
            _loc4_ = new Skill17CatchSkill(this.gameObject,this._parent,this._parent.gameObject);
            g2.addComponent(_loc4_);
            g2.Awake();
         }
         this.skill.loopNum--;
      }
      
      override protected function Destroy1() : void
      {
         super.Destroy1();
         if(this.g2)
         {
            this.g2.Destroy();
            this.g2 = null;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         if(this.g2)
         {
            this.g2.setPosition(this.gameObject.Position.clone());
         }
         super.doInAdvance(param1);
      }
      
      override protected function backToParent() : void
      {
         this.skill.loopNum--;
         var _loc1_:GameObject = this._parent.gameObject;
         _shootTime = GameFrame.time;
         _shootMilliSecond = GameFrame.millisecond;
         var _loc3_:Vector2D = this.gameObject.maxVelocity.clone();
         var _loc2_:Vector2D = _loc3_.multiply(-1);
         this.gameObject.setMaxVelocity(_loc2_);
         _loc2_ = GameFrame.normalToBodyVelocity(_loc2_.x,_loc2_.y);
         rigidbody.Velocity = _loc2_;
         rigidbody.gravMass = 0;
      }
   }
}

