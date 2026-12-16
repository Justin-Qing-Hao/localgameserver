package prefabs.scripts
{
   import com.wdcgame.engine.animation.MovieClipAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import flash.geom.Rectangle;
   
   public class PlayMapMovieClip extends ComponentBase
   {
      
      private var _rect:Rectangle;
      
      private var _assetLinks:Array;
      
      private var _total:int;
      
      private var _manis:Vector.<MovieClipAnimator> = new Vector.<MovieClipAnimator>();
      
      public function PlayMapMovieClip()
      {
         super();
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         var _loc4_:Class = null;
         var _loc8_:int = 0;
         var _loc2_:MovieClipAnimator = null;
         var _loc5_:int = 0;
         super.TriggerIn(param1);
         var _loc3_:Array = this.gameObject.objectVo.properties.rect.split(";");
         this._rect = new Rectangle(_loc3_[0],_loc3_[1],_loc3_[2],_loc3_[3]);
         this._assetLinks = this.gameObject.objectVo.properties.assetLinks.split(";");
         this._total = this.gameObject.objectVo.properties.total;
         var _loc6_:String = GameFrame.battleModelManager.levelInfo.Config.mapURL;
         _loc6_ = AssetsURL.getMapURL(_loc6_) + ".swf";
         var _loc7_:AssetItem = AssetManager.getIns().getAsset(_loc6_);
         _loc8_ = 0;
         while(_loc8_ < this._assetLinks.length)
         {
            _loc4_ = _loc7_.getClass(this._assetLinks[_loc8_]) as Class;
            this._assetLinks[_loc8_] = _loc4_;
            _loc8_++;
         }
         var _loc9_:int = 0;
         while(_loc9_ < this._total)
         {
            _loc2_ = new MovieClipAnimator(null);
            _loc2_.Display.x = Math.random() * this._rect.width + this._rect.x;
            _loc2_.Display.y = this._rect.y;
            _loc2_.Fps = 30;
            _loc5_ = 1;
            _loc4_ = this._assetLinks[int(this._assetLinks.length * Math.random())];
            _loc2_.DirectPlay(_loc4_,_loc5_);
            _loc2_.getClip("").GotoAndPlay(_loc2_.getClip("").totalFrame * Math.random());
            this.gameObject.addComponent(_loc2_);
            _manis.push(_loc2_);
            _loc9_++;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         super.doInAdvance(param1);
         var _loc3_:int = 0;
         while(_loc3_ < this._total)
         {
            _loc2_ = _manis[_loc3_].currentFrame >= _manis[_loc3_].TotalFrame - 1;
            if(_loc2_)
            {
               _manis[_loc3_].Display.x = Math.random() * this._rect.width + this._rect.x;
            }
            _loc3_++;
         }
      }
   }
}

