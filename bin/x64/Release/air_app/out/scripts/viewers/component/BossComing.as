package viewers.component
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.GameObjectPool;
   import com.wdcgame.engine.model.IObjectPool;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.wui.components.Component;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   
   public class BossComing extends Component implements IAnimatable, IObjectPool
   {
      
      public static const NAME:String = "bossComing";
      
      private var mc:MovieClip;
      
      public function BossComing(param1:DisplayObjectContainer = null, param2:Number = 0, param3:Number = 0)
      {
         super(param1,param2,param3);
      }
      
      override protected function init() : void
      {
         super.init();
         var _loc1_:Class = AssetManager.getIns().getClass("mission","bossComing");
         if(_loc1_)
         {
            mc = new _loc1_();
            addChild(mc);
            mc.gotoAndStop(mc.totalFrames);
            mc.cacheAsBitmap = true;
            this.visible = false;
            this.mouseChildren = this.mouseEnabled = false;
         }
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(mc)
         {
            mc.gotoAndStop(mc.currentFrame + 1);
            if(mc.currentFrame >= mc.totalFrames)
            {
               GameObjectPool.getIns().addGameObject(this,"bossComing");
            }
         }
      }
      
      override public function Destroy() : void
      {
         GameFrame.juggler.remove(this);
         this.visible = false;
      }
      
      public function SetActive(param1:Boolean) : void
      {
         if(param1)
         {
            mc.gotoAndStop(1);
            GameFrame.juggler.add(this);
            this.visible = true;
         }
         else
         {
            GameFrame.juggler.remove(this);
            this.visible = false;
            mc.gotoAndStop(mc.totalFrames);
         }
      }
      
      public function SetParent(param1:Object) : void
      {
         param1.addChild(this);
      }
   }
}

