package viewers.component
{
   import com.wdcgame.engine.animation.Tween;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.SpriteRender;
   import com.wdcgame.engine.textures.Texture;
   
   public class WuShuanImage extends SpriteRender
   {
      
      public function WuShuanImage(param1:Texture)
      {
         super(param1);
         var _loc2_:Tween = new Tween(this.Display,1);
         _loc2_.animate("alpha",0);
         _loc2_.onComplete = Onc;
         GameFrame.juggler.add(_loc2_);
      }
      
      private function Onc(param1:*) : void
      {
         this.texture.bd.dispose();
         this.gameObject.Destroy();
      }
   }
}

