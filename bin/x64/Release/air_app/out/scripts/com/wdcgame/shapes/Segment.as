package com.wdcgame.shapes
{
   import com.wdcgame.utils.Vector2D;
   import com.wdcgame.utils.VoBasic;
   import flash.display.Shape;
   
   public class Segment extends VoBasic
   {
      
      public var display:Shape;
      
      public var points:Vector.<Vector2D>;
      
      public function Segment()
      {
         super();
         this.points = new Vector.<Vector2D>();
      }
      
      public function Debug() : void
      {
         var _loc1_:int = 0;
         if(!display)
         {
            display = new Shape();
         }
         display.graphics.clear();
         display.graphics.lineStyle(1,0 * Math.random(),1);
         display.graphics.beginFill(65280,0.4);
         display.graphics.moveTo(points[0].x,points[0].y);
         _loc1_ = 1;
         while(_loc1_ < points.length)
         {
            display.graphics.lineTo(points[_loc1_].x,points[_loc1_].y);
            _loc1_++;
         }
         display.graphics.lineTo(points[0].x,points[0].y);
         display.graphics.endFill();
      }
      
      public function Destroy() : void
      {
         if(display)
         {
            display.graphics.clear();
            display.parent.removeChild(display);
         }
      }
   }
}

