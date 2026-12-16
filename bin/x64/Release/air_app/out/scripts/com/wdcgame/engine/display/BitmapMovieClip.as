package com.wdcgame.engine.display
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.textures.Texture;
   
   public class BitmapMovieClip extends BitmapClip
   {
      
      private var _isp2:Boolean;
      
      public function BitmapMovieClip(param1:Vector.<Texture>, param2:int, param3:int = 30)
      {
         super(param1);
         this.Fps = param3;
         this.loop = param2;
      }
      
      override public function Play() : void
      {
         super.Play();
         GameFrame.juggler.add(this);
      }
      
      public function Play2() : void
      {
         super.Play();
         _isp2 = true;
         GameFrame.juggler2.add(this);
      }
      
      override public function Stop() : void
      {
         super.Stop();
         Destroy();
      }
      
      override public function Destroy() : void
      {
         if(_isp2)
         {
            GameFrame.juggler2.remove(this);
         }
         else
         {
            GameFrame.juggler.remove(this);
         }
         super.Destroy();
      }
   }
}

