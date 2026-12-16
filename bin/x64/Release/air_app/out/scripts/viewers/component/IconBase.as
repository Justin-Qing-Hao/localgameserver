package viewers.component
{
   import com.wdcgame.engine.display.ImageLoader;
   import com.wdcgame.engine.textures.Texture;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import modules.utils.prop.Prop;
   import org.moon.TipsManager;
   
   public class IconBase extends ImageLoader
   {
      
      private var center:Boolean;
      
      private var prop:Prop;
      
      private var tipSprite:Sprite;
      
      public function IconBase(param1:String, param2:Function = null, param3:String = null, param4:Boolean = true)
      {
         this.center = param4;
         super(param1,param2,param3);
      }
      
      override protected function onGetTexture(param1:Texture) : void
      {
         super.onGetTexture(param1);
         if(this.center)
         {
            param1.pivot = new Point(-param1.bd.width / 2,-param1.bd.height / 2);
            this.x += param1.pivot.x;
            this.y += param1.pivot.y;
         }
      }
      
      public function addTip(param1:Number, param2:Sprite) : void
      {
         prop = new Prop(param1);
         param2.addEventListener("mouseOver",__over);
         this.tipSprite = param2;
         param2.addEventListener("removedFromStage",_remove);
      }
      
      protected function _remove(param1:Event) : void
      {
         if(!this.tipSprite)
         {
            return;
         }
         this.tipSprite.removeEventListener("removedFromStage",_remove);
         this.tipSprite.removeEventListener("mouseOver",__over);
         this.tipSprite = null;
      }
      
      protected function __over(param1:Event) : void
      {
         TipsManager.getIns().ShowPropTips(prop,this,"");
      }
      
      override public function Destroy() : void
      {
         super.Destroy();
      }
   }
}

