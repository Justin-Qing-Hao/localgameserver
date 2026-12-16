package viewers.component
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.BitmapClip;
   import com.wdcgame.engine.textures.Texture;
   import models.managers.BattleModelManager;
   
   public class HurtEffect extends BitmapClip
   {
      
      private var _isp2:Boolean;
      
      public function HurtEffect(param1:Vector.<Texture>, param2:int, param3:int = 30)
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
      
      override public function Stop() : void
      {
         super.Stop();
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
         GameFrame.juggler.remove(this);
         BattleModelManager.getIns().pushHurtEffectAll(this);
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

