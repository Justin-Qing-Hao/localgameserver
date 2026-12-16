package com.wdcgame.filters
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.IDelete;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.utils.ColorUtils;
   import flash.geom.ColorTransform;
   
   public class ColorTransformAnimation implements IAnimatable, IDelete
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
      
      public function ColorTransformAnimation(param1:uint, param2:GameObject, param3:BuffVO)
      {
         super();
         this._buff = param3;
         this._color = param1;
         this._gameObject = param2;
         Start();
      }
      
      public function Start() : void
      {
         _old = new ColorTransform();
         GameFrame.juggler.add(this);
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(_buff && _buff.Deleted)
         {
            Destroy();
            return;
         }
         _new = ColorUtils.getColorTransform(this._color,_glow);
         _new.alphaMultiplier = this._gameObject.alpha;
         this._gameObject.transform.colorTransform = _new;
         _glow += _glowStep * _glowDir;
         if(_glow <= 0)
         {
            _glow = 0;
            _glowDir = 0;
            _wait = _wait + 1;
            if(_wait >= 10)
            {
               _wait = 0;
               _glowDir = 1;
            }
         }
         else if(_glow >= _glowT)
         {
            _glow = _glowT;
            _glowDir = -1;
         }
      }
      
      public function Destroy() : void
      {
         this._gameObject.transform.colorTransform = _old;
         GameFrame.juggler.remove(this);
         this._buff = null;
         this._gameObject = null;
      }
   }
}

