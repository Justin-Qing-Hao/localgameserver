package com.wdcgame.engine.display.effects
{
   import com.wdcgame.engine.animation.IAnimatable;
   import flash.display.Shape;
   
   public class LineShadowFollow extends Shape implements IAnimatable
   {
      
      private var _sx:int;
      
      private var _sy:int;
      
      private var _ex:int;
      
      private var _ey:int;
      
      private var _lineSize:Number;
      
      private var _deleted:Boolean;
      
      private var _oldSize:Number;
      
      private var color:uint;
      
      private var dir:Number = 4;
      
      public function LineShadowFollow(param1:int, param2:int, param3:int, param4:int, param5:int, param6:uint)
      {
         super();
         this.color = param6;
         _lineSize = param5;
         _oldSize = _lineSize;
         _ey = param4;
         _ex = param3;
         _sy = param2;
         _sx = param1;
         draw();
      }
      
      private function draw() : void
      {
         graphics.clear();
         graphics.lineStyle(_lineSize,this.color,_lineSize / _oldSize);
         graphics.moveTo(_sx,_sy);
         graphics.lineTo(_ex,_ey);
      }
      
      public function destroy() : void
      {
         _deleted = true;
         graphics.clear();
         this.parent.removeChild(this);
      }
      
      public function advanceTime(param1:Number) : void
      {
         draw();
         _lineSize -= 0.25;
         if(_lineSize < 1)
         {
            destroy();
         }
      }
      
      public function get deleted() : Boolean
      {
         return _deleted;
      }
      
      public function updown() : void
      {
         this.y += dir;
         if(this.y >= 20)
         {
            dir = -dir;
         }
         if(this.y < 0)
         {
            dir = -dir;
         }
      }
   }
}

