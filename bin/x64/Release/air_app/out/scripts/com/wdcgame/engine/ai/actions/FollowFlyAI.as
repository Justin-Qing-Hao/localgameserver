package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.steering.CarBase;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   
   public class FollowFlyAI extends WalkAI
   {
      
      public var parent:IAIUnit;
      
      private var targetPos:Vector2D;
      
      private var offset:Point;
      
      private var _car:CarBase;
      
      private var char:CharEntity;
      
      public function FollowFlyAI(param1:IAIUnit, param2:IAIUnit, param3:Number = 2147483647, param4:Point = null)
      {
         this.offset = param4;
         this.parent = param2;
         super(param1,param3);
      }
      
      override protected function initWalkDir() : void
      {
         targetPos = this.parent.GetPosition().clone();
         _walkDir = targetPos.subtract(this.target.GetPosition());
         _walkDir.normalize();
      }
      
      override protected function doInAdvance() : void
      {
         var _loc2_:Vector2D = null;
         var _loc3_:Vector2D = null;
         var _loc1_:Vector2D = null;
         super.doInAdvance();
         if(parent)
         {
            _loc2_ = parent.gameObject.Position.clone();
            _loc2_.x += parent.gameObject.DirectionX * offset.x;
            _loc2_.y += offset.y;
            _car.arrive(_loc2_);
            _car.advanceTime(0.03333333333333333);
            _loc3_ = _car.Velocity.clone();
            _loc1_ = GameFrame.normalToBodyVelocity(_loc3_.x,_loc3_.y);
            _loc3_.setXY(_loc1_.x,_loc1_.y);
            _walkDir.setXY(0,0);
            this.target.ToWalk(_walkDir);
            if(!char)
            {
               char = CharEntity(this.target.gameObject.getComponent(CharEntity));
            }
            char.SetBodyVelocity(_loc3_.x,_loc3_.y);
         }
         else
         {
            this.target.gameObject.visible = false;
            this.target.GoToDie();
         }
      }
      
      override protected function init() : void
      {
         _car = new CarBase();
         _car.MaxSpeed = target.GetWalkSpeed();
         var _loc1_:Vector2D = this.target.gameObject.Position.clone();
         _car.Position = _loc1_;
         _car.Velocity = new Vector2D(1,0);
         _car.MaxForce = 20;
         _car.arrivalDistance = 100;
         super.init();
      }
      
      override protected function toWalk() : void
      {
         if(_nowTime < this._totalTime)
         {
            super.toWalk();
         }
      }
      
      override protected function initWalkTime() : void
      {
      }
   }
}

