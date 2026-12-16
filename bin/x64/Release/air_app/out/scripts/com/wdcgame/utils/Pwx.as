package com.wdcgame.utils
{
   import com.wdcgame.engine.animation.IAnimatable;
   import flash.display.Graphics;
   import flash.display.Sprite;
   import flash.geom.Point;
   
   public class Pwx implements IAnimatable
   {
      
      private var startPt:Point;
      
      public var endPt:Point;
      
      private var vertexPt:Point;
      
      private var a:Number;
      
      private var b:Number;
      
      private var c:Number;
      
      private var _position:Vector2D = Vector2D.zero;
      
      private var _speedx:Number;
      
      private var g:Graphics;
      
      private var _velocity:Vector2D = Vector2D.zero;
      
      private var _time:Number = 0;
      
      public function Pwx(param1:Point, param2:Point, param3:Number, param4:Number = 140, param5:Boolean = false)
      {
         super();
         this._speedx = param3;
         startPt = param1;
         endPt = param2;
         var _loc6_:Point = endPt.subtract(startPt);
         if(_loc6_.x < 0)
         {
            this._speedx *= -1;
         }
         if(Math.abs(_loc6_.x) < param3 / 2 && !param5)
         {
            this._speedx = _loc6_.x * 1.5;
         }
         this._position.setXY(startPt.x,startPt.y);
         parse(param4);
      }
      
      private function parse(param1:Number = 140) : void
      {
         vertexPt = new Point(startPt.x + (endPt.x - startPt.x) / 2,endPt.y - param1);
         var _loc7_:Number = startPt.x;
         var _loc5_:Number = endPt.x;
         var _loc6_:Number = vertexPt.x;
         var _loc2_:Number = startPt.y;
         var _loc3_:Number = endPt.y;
         var _loc4_:Number = vertexPt.y;
         b = ((_loc2_ - _loc4_) * (_loc7_ * _loc7_ - _loc5_ * _loc5_) - (_loc2_ - _loc3_) * (_loc7_ * _loc7_ - _loc6_ * _loc6_)) / ((_loc7_ - _loc6_) * (_loc7_ * _loc7_ - _loc5_ * _loc5_) - (_loc7_ - _loc5_) * (_loc7_ * _loc7_ - _loc6_ * _loc6_));
         a = (_loc2_ - _loc3_ - b * (_loc7_ - _loc5_)) / (_loc7_ * _loc7_ - _loc5_ * _loc5_);
         c = _loc2_ - a * _loc7_ * _loc7_ - b * _loc7_;
      }
      
      public function getArriveTime() : Number
      {
         var _loc2_:Point = endPt.subtract(startPt);
         return _loc2_.x / _speedx;
      }
      
      public function getY(param1:Number) : Number
      {
         return a * param1 * param1 + b * param1 + c;
      }
      
      public function advanceTime(param1:Number) : void
      {
         _velocity.setXY(param1 * _speedx,getY(this._position.x + param1 * _speedx) - this.Position.y);
         this._position = Position.add(Velocity);
         this._time += param1;
      }
      
      public function DebugDraw(param1:Sprite) : void
      {
         if(!g)
         {
            g = param1.graphics;
            g.lineStyle(1);
            g.moveTo(startPt.x,startPt.y);
         }
         g.lineTo(_position.x,_position.y);
      }
      
      public function get Position() : Vector2D
      {
         return _position;
      }
      
      public function get Velocity() : Vector2D
      {
         return _velocity;
      }
      
      public function get time() : Number
      {
         return _time;
      }
   }
}

