package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.steering.CarBase;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   import prefabs.scripts.roles.yys.YyDogEntity;
   
   public class DogFollowAI implements IAnimatable
   {
      
      public var parent:GameObject;
      
      private var targetPos:Vector2D;
      
      private var offset:Point;
      
      private var _car:CarBase;
      
      private var char:CharEntity;
      
      private var walkDir:Vector2D = Vector2D.zero;
      
      private var walkSpeed:int;
      
      private var tag:String;
      
      private var _adjustSpeeByDistance:Number;
      
      private var _currMaxSpeed:Number;
      
      public function DogFollowAI(param1:CharEntity, param2:GameObject, param3:Point, param4:int = -1)
      {
         super();
         this.walkSpeed = param4;
         this.offset = param3;
         this.parent = param2;
         this.char = param1;
         this.tag = param1 is YyDogEntity ? "fox" : null;
         init();
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc5_:Vector2D = null;
         var _loc3_:Boolean = false;
         var _loc4_:Vector2D = null;
         var _loc2_:Vector2D = null;
         if(parent)
         {
            char.body.Velocity.x = 0;
            _loc5_ = Vector2D.getV2(parent.Position.x,parent.Position.y);
            _loc5_.x = _loc5_.x + parent.DirectionX * offset.x;
            _loc5_.y += offset.y;
            _loc3_ = true;
            if(this.char)
            {
               _loc3_ = this.char.OnCalFollowTargetPos(_loc5_);
            }
            if(_adjustSpeeByDistance > 0)
            {
               _loc4_ = Vector2D.getV2(_loc5_.x,_loc5_.y);
               _car.MaxSpeed = getNewMaxSpeed(_loc4_.subtractWeak(_car.Position));
               _loc4_.dispose();
            }
            _car.arrive(_loc5_);
            _car.advanceTime(0.03333333333333333);
            _loc5_.dispose();
            _loc2_ = GameFrame.normalToBodyVelocityWeak(_car.Velocity.x,_car.Velocity.y);
            if(this.tag == "fox" && Math.round(_loc2_.angle2) == 90 || Math.round(_loc2_.angle2) == 270)
            {
               _loc3_ = false;
            }
            if(_loc2_.x > 0)
            {
               walkDir.x = 1;
            }
            else
            {
               walkDir.x = -1;
            }
            if(offset.y != 0)
            {
               if(_loc2_.y > 0)
               {
                  walkDir.y = 1;
               }
               else
               {
                  walkDir.y = -1;
               }
            }
            if(!_loc3_)
            {
               walkDir.x = parent.DirectionX;
            }
            if(this.char.CurrentState == "idle")
            {
               walkDir.x = this.parent.DirectionX;
            }
            this.char.ToWalk(walkDir);
            if(offset.y != 0)
            {
               char.gameObject.setPositionXY(_car.Position.x,_car.Position.y);
            }
            else
            {
               char.gameObject.setPositionXY(_car.Position.x,char.gameObject.Position.y);
            }
            _loc2_.dispose();
         }
      }
      
      private function getNewMaxSpeed(param1:Vector2D) : Number
      {
         var _loc2_:Number = 0;
         if(param1.length >= _adjustSpeeByDistance / 2)
         {
            _loc2_ = param1.length - _adjustSpeeByDistance / 2;
         }
         return this._currMaxSpeed + _loc2_;
      }
      
      protected function init() : void
      {
         _car = new CarBase();
         _car.MaxSpeed = 300;
         var _loc1_:Vector2D = this.char.GetPosition().clone();
         _car.Position = _loc1_;
         _car.Velocity = new Vector2D(1,0);
         _car.MaxForce = 20;
         _car.arrivalDistance = 100;
         if(this.walkSpeed > -1)
         {
            _car.MaxSpeed = this.walkSpeed;
         }
         this._currMaxSpeed = _car.MaxSpeed;
      }
      
      public function ResetOffset(param1:Number, param2:Number) : void
      {
         if(isNaN(param1) == false)
         {
            this.offset.x = param1;
         }
         if(isNaN(param2) == false)
         {
            this.offset.y = param2;
         }
      }
      
      public function ResetPos(param1:Vector2D) : void
      {
         if(_car)
         {
            _car.Position = param1;
         }
      }
      
      public function ResetVel() : void
      {
         if(_car)
         {
            _car.Velocity.setXY(1,0);
         }
      }
      
      public function destroy() : void
      {
         _car = null;
         char = null;
         parent = null;
         offset = null;
         targetPos = null;
         walkDir = null;
      }
      
      public function adjustSpeeByDistance(param1:Number) : void
      {
         _adjustSpeeByDistance = param1;
      }
   }
}

