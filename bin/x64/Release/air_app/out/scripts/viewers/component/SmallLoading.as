package viewers.component
{
   import com.wdcgame.bitmap.BitmapUtils;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.GameData;
   import models.constants.Const;
   
   public class SmallLoading extends Sprite
   {
      
      public function SmallLoading()
      {
         super();
         drawUI();
      }
      
      private function drawUI() : void
      {
         var _loc3_:AssetItem = AssetManager.getIns().getAsset(ResourceManager.getIns().getAssetURLByName("preload"));
         var _loc2_:Class = _loc3_.loaderInfo.applicationDomain.getDefinition("load_mc") as Class;
         var _loc4_:MovieClip = new _loc2_();
         var _loc1_:Bitmap = BitmapUtils.createBlackBitmap();
         _loc1_.alpha = 0.1;
         _loc1_.width = _loc1_.height = 4000;
         _loc1_.x = -_loc1_.width / 2;
         _loc1_.y = -_loc1_.height / 2;
         _loc4_.addChild(_loc1_);
         _loc4_.x = GameData.STAGE_WIDTH / 2;
         _loc4_.y = GameData.STAGE_HEIGHT / 2;
         _loc4_.name = Const.NF_SHOW_LOADING_WAIT;
         addChild(_loc4_);
      }
   }
}

