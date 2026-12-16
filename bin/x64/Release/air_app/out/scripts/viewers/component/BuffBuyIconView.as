package viewers.component
{
   import com.wdcgame.engine.display.MovieButton;
   import com.wdcgame.engine.model.buff.BuffBuyConfigVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class BuffBuyIconView extends Sprite
   {
      
      private var _buff:BuffBuyConfigVO;
      
      public function BuffBuyIconView(param1:BuffBuyConfigVO)
      {
         var _loc2_:String = null;
         super();
         this._buff = param1;
         _loc2_ = _loc2_ = AssetsURL.getIconUrl(param1.swf);
         this.buttonMode = true;
         AssetManager.getIns().loadAsset(_loc2_,"swf",onC);
      }
      
      private function onC(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         var _loc4_:Class = _loc2_.getClass("btn") as Class;
         var _loc3_:MovieClip = new _loc4_();
         this.addChild(_loc3_);
         new MovieButton(_loc3_,this.onClick);
      }
      
      private function onClick(param1:*) : void
      {
      }
      
      public function get buff() : BuffBuyConfigVO
      {
         return _buff;
      }
   }
}

