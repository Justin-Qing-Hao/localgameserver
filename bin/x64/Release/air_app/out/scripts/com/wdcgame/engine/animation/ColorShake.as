package com.wdcgame.engine.animation
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.utils.ColorUtils;
   import flash.display.DisplayObject;
   import flash.geom.ColorTransform;
   
   public class ColorShake implements IAnimatable
   {
      
      private var _totalTime:Number;
      
      private var _inter:Number;
      
      private var _dis:DisplayObject;
      
      private var _old:ColorTransform;
      
      private var _new:ColorTransform;
      
      private var _color:uint;
      
      private var _time:Number = 0;
      
      private var _cs:Array = [];
      
      public function ColorShake(param1:DisplayObject, param2:uint, param3:Number = 0.33, param4:Number = 0.4, param5:Boolean = false)
      {
         super();
         this._color = param2;
         this._dis = param1;
         this._inter = param3;
         this._totalTime = param4;
         if(param5)
         {
            Start();
         }
      }
      
      public function Start() : void
      {
         _old = new ColorTransform();
         _new = ColorUtils.getColorTransform(this._color,0.75);
         _cs.push(_old,_new);
         this._dis.transform.colorTransform = _new;
         GameFrame.juggler.add(this);
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc2_:ColorTransform = null;
         _time += param1;
         if(_time >= _inter)
         {
            _time -= _inter;
            _loc2_ = _cs.shift();
            this._dis.transform.colorTransform = _loc2_;
            _cs.push(_loc2_);
         }
         _totalTime -= param1;
         if(_totalTime <= 0)
         {
            Destroy();
         }
      }
      
      public function Destroy() : void
      {
         this._dis.transform.colorTransform = _old;
         GameFrame.juggler.remove(this);
         OnDestroy();
      }
      
      public function OnDestroy() : void
      {
      }
   }
}

