package com.wdcgame.engine.display
{
   import com.wdcgame.engine.animation.AnimationClip;
   import com.wdcgame.engine.textures.Texture;
   import flash.display.Bitmap;
   import flash.geom.Point;
   
   public class BitmapClip extends AnimationClip
   {
      
      private var _ts:Vector.<Texture>;
      
      private var _bp:Bitmap = new Bitmap(null,"auto",true);
      
      private var _smoothing:Boolean;
      
      private var _rendered:Boolean;
      
      public function BitmapClip(param1:Vector.<Texture>)
      {
         this.addChild(this._bp);
         _ts = param1;
         super();
      }
      
      override public function Destroy() : void
      {
         super.Destroy();
         if(_ts && _ts.length > 0)
         {
            _ts.length = 0;
         }
         _ts = null;
         this._bp = null;
      }
      
      override protected function init() : void
      {
         super.init();
         _totalFrames = _ts.length;
      }
      
      override protected function render() : void
      {
         super.render();
         var _loc1_:Boolean = false;
         if(_loc1_)
         {
         }
         if(_totalFrames > 1)
         {
            _loc1_ = true;
         }
         else if(!_rendered)
         {
            _loc1_ = true;
         }
         if(_loc1_)
         {
            _bp.bitmapData = _ts[currentFrame].bd;
            if(_smoothing)
            {
               _bp.smoothing = _smoothing;
            }
         }
         updatePosition();
         _rendered = true;
      }
      
      public function updatePosition() : void
      {
         var _loc1_:int = currentFrame;
         if(_loc1_ == 0)
         {
         }
         var _loc2_:Point = _ts[_loc1_].pivot;
         if(_loc2_.x == this._bp.x && _loc2_.y == this._bp.y)
         {
            return;
         }
         this._bp.x = _loc2_.x;
         this._bp.y = _loc2_.y;
      }
      
      override public function get totalFrame() : int
      {
         return _ts.length;
      }
      
      override public function set smoothing(param1:Boolean) : void
      {
         super.smoothing = param1;
         _smoothing = param1;
      }
   }
}

