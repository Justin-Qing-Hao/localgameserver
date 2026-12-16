package viewers.component
{
   import com.wdcgame.engine.animation.Tween;
   import com.wdcgame.engine.core.GameFrame;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   
   public class SkillComing extends Bitmap
   {
      
      private var _ts:Array = [];
      
      public function SkillComing(param1:BitmapData = null, param2:String = "auto", param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
      
      public function Start() : void
      {
         this.alpha = 0;
         this.x = -100;
         this.y = 80;
         var _loc1_:Tween = new Tween(this,0.23333333333333334);
         _loc1_.fadeTo(1);
         _loc1_.animate("x",350);
         GameFrame.juggler.add(_loc1_);
         _ts.push(_loc1_);
         GameFrame.juggler.delayCall(this.moveOut,2);
      }
      
      public function moveOut() : void
      {
         var _loc1_:Tween = null;
         if(this._ts.length == 2)
         {
            return;
         }
         _loc1_ = new Tween(this,0.23333333333333334);
         _ts.push(_loc1_);
         _loc1_.fadeTo(0);
         _loc1_.animate("x",627);
         GameFrame.juggler.add(_loc1_);
         GameFrame.juggler.delayCall(this.Destroy,0.26666666666666666);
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

