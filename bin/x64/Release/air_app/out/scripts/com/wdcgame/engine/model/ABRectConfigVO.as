package com.wdcgame.engine.model
{
   import com.wdcgame.utils.VoBasic;
   import flash.geom.Rectangle;
   import nape.geom.Vec2;
   
   public class ABRectConfigVO extends VoBasic
   {
      
      public var name:String;
      
      public var x:Number;
      
      public var y:Number;
      
      public var width:Number;
      
      public var height:Number;
      
      public var pivotX:Number;
      
      public var pivotY:Number;
      
      public var rec:Rectangle;
      
      public var polyPoints:Array;
      
      public function ABRectConfigVO()
      {
         super();
      }
      
      public function initRect() : void
      {
         this.rec = new Rectangle(this.x,this.y,this.width,this.height);
         if(this.rec.width == 0)
         {
            this.rec.width = 1;
         }
         if(this.rec.height == 0)
         {
            this.rec.height = 1;
         }
      }
      
      public function initPoly(param1:XML) : void
      {
         var _loc4_:int = 0;
         var _loc3_:String = param1.@["points"];
         polyPoints = [];
         var _loc2_:Array = _loc3_.split(",");
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            polyPoints.push(new Vec2(Number(_loc2_[_loc4_]),Number(_loc2_[_loc4_ + 1])));
            _loc4_ += 2;
         }
      }
   }
}

