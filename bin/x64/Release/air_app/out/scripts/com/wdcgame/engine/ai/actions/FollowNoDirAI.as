package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.steering.CarBase;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   
   public class FollowNoDirAI implements IAnimatable
   {
      
      public var parent:GameObject;
      
      private var targetPos:Vector2D;
      
      private var offset:Point;
      
      private var _car:CarBase;
      
      private var char:CharEntity;
      
      private var walkDir:Vector2D = Vector2D.zero;
      
      private var walkSpeed:int;
      
      public function FollowNoDirAI(param1:CharEntity, param2:GameObject, param3:Point, param4:int = -1)
      {
         super();
         this.walkSpeed = param4;
         this.offset = param3;
         this.parent = param2;
         this.char = param1;
         init();
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc3_:Vector2D = null;
         var _loc4_:Vector2D = null;
         var _loc2_:Vector2D = null;
         if(parent)
         {
            char.body.Velocity.x = 0;
            _loc3_ = parent.Position.clone();
            _loc3_.x += parent.DirectionX * offset.x;
            _loc3_.y += offset.y;
            _car.arrive(_loc3_);
            _car.advanceTime(0.03333333333333333);
            _loc4_ = _car.Velocity.clone();
            _loc2_ = GameFrame.normalToBodyVelocity(_loc4_.x,_loc4_.y);
            if(offset.y != 0)
            {
               _loc4_.setXY(_loc2_.x,_loc2_.y);
            }
            else
            {
               _loc4_.setXY(_loc2_.x,0);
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
            if(offset.y != 0)
            {
               char.gameObject.setPositionXY(_car.Position.x,_car.Position.y);
            }
            else
            {
               char.gameObject.setPositionXY(_car.Position.x,char.gameObject.Position.y);
            }
         }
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
   }
}

