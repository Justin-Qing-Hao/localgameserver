package com.wdcgame.engine.display
{
   import com.wdcgame.engine.textures.Texture;
   import flash.display.Bitmap;
   import flash.geom.Point;
   
   public class SpriteRender extends ComponentBase
   {
      
      private var _bp:Bitmap;
      
      private var _texture:Texture;
      
      public function SpriteRender(param1:Texture)
      {
         super();
         this._texture = param1;
         this._bp = new Bitmap();
         this.Display.addChild(this._bp);
         this.updateEnabled = false;
         render();
      }
      
      public function get texture() : Texture
      {
         return _texture;
      }
      
      public function setTexture(param1:Texture) : void
      {
         _texture = param1;
         render();
      }
      
      protected function render() : void
      {
         _bp.bitmapData = _texture.bd;
         _bp.smoothing = true;
         updatePosition();
      }
      
      public function updatePosition() : void
      {
         var _loc1_:Point = _texture.pivot;
         if(_loc1_.x == this._bp.x && _loc1_.y == this._bp.y)
         {
            return;
         }
         this._bp.x = _loc1_.x;
         this._bp.y = _loc1_.y;
      }
   }
}

