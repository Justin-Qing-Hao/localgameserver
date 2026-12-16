package com.wdcgame.engine.display
{
   import com.wdcgame.engine.textures.Texture;
   import flash.display.Bitmap;
   
   public class Image extends Bitmap
   {
      
      private var _texture:Texture;
      
      public function Image(param1:Texture)
      {
         super();
         if(param1)
         {
            initDisplay(param1);
         }
      }
      
      public function setTexture(param1:Texture) : void
      {
         if(param1)
         {
            initDisplay(param1);
         }
      }
      
      protected function initDisplay(param1:Texture) : void
      {
         _texture = param1;
         this.bitmapData = _texture.bd;
      }
      
      public function Destroy() : void
      {
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
      }
   }
}

