package com.wdcgame.utils
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.shapes.Segment;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.utils.getTimer;
   import nape.geom.Vec2;
   
   public class Debug
   {
      
      private static var _lines:Sprite;
      
      public function Debug()
      {
         super();
      }
      
      public static function Log(... rest) : void
      {
         var _loc3_:Number = getTimer();
         var _loc2_:String = "-->" + rest + "\n";
      }
      
      public static function DrawLine(param1:Segment) : void
      {
         param1.Debug();
         GameFrame.scene.addChild(param1.display);
      }
      
      public static function Dot(param1:Vector2D, param2:int = 10) : void
      {
         trace("targetPostion : " + param1);
         var _loc3_:Shape = new Shape();
         _loc3_.graphics.beginFill(16711680);
         _loc3_.graphics.drawCircle(0,0,param2);
         _loc3_.graphics.endFill();
         GameFrame.scene.addChild(_loc3_);
         _loc3_.x = param1.x;
         _loc3_.y = param1.y;
      }
      
      public static function Ray(param1:Vector2D, param2:Vec2, param3:Number) : void
      {
         Dot(param1,4);
         var _loc5_:Shape = new Shape();
         _loc5_.x = 0;
         _loc5_.y = 0;
         _loc5_.graphics.lineStyle(1);
         _loc5_.graphics.moveTo(param1.x,param1.y);
         var _loc4_:Number = param1.x + param2.x * param3;
         var _loc6_:Number = param1.y + param2.y * param3;
         _loc5_.graphics.lineTo(_loc4_,_loc6_);
         Dot(new Vector2D(_loc4_,_loc6_),4);
      }
   }
}

