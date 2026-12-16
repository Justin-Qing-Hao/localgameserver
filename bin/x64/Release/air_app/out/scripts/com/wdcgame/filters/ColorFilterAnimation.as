package com.wdcgame.filters
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.IDelete;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.utils.ColorUtils;
   import flash.display.DisplayObject;
   import flash.filters.GlowFilter;
   import flash.geom.ColorTransform;
   
   public class ColorFilterAnimation implements IAnimatable, IDelete
   {
      
      private var _glowStep:Number = 0.1;
      
      private var _glowT:Number = 0.55;
      
      private var _glow:Number = 0;
      
      private var _glowDir:int = 1;
      
      private var _gameObject:GameObject;
      
      private var _color:uint;
      
      private var _buff:BuffVO;
      
      private var _old:ColorTransform;
      
      private var _new:ColorTransform;
      
      private var _wait:int = 0;
      
      private var gameObject:DisplayObject;
      
      private var colors:Array;
      
      private var startValue:Object;
      
      private var endValue:Object;
      
      private var currentTime:Number = 0;
      
      private var totalTime:Number;
      
      private var _currtColor:Number;
      
      private var _glowFilter:GlowFilter;
      
      private var colors2:Array;
      
      private var sourceFilters:Filters;
      
      private var fvo:FilterVO;
      
      public function ColorFilterAnimation(param1:DisplayObject, param2:Number, param3:Array, param4:Filters)
      {
         super();
         this.sourceFilters = param4;
         this.colors = param3;
         this.gameObject = param1;
         this.totalTime = param2;
         _glowFilter = new GlowFilter(param3[0],1,5,5,3);
         fvo = new FilterVO("",_glowFilter);
         this.sourceFilters.push(fvo);
         start();
      }
      
      private function start() : void
      {
         colors2 = ColorUtils.changeColorto(this.colors[0],this.colors[1],10);
      }
      
      public function advanceTime(param1:Number) : void
      {
         _currtColor = colors2.shift();
         _glowFilter.color = _currtColor;
         this.gameObject.filters = this.sourceFilters.filters;
         if(colors2.length == 0)
         {
            this.colors = this.colors.reverse();
            start();
         }
      }
      
      public function Destroy() : void
      {
         this.sourceFilters.remove(this.fvo);
         this.gameObject.filters = this.sourceFilters.filters;
      }
   }
}

