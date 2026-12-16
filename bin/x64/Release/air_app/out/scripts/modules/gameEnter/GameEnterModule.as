package modules.gameEnter
{
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import modules.utils.Unify;
   import platforms.PlatformModelManager;
   
   public class GameEnterModule extends BasicModule
   {
      
      public function GameEnterModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         this.addBackground();
         this.addVersion();
         this.addDemoToken();
         this.checkOnlyShowRecord();
         if(PlatformModelManager.air)
         {
            mainPanel.addChild(new ZmOnlineBtnBack());
         }
      }
      
      private function addDemoToken() : void
      {
         if(GameData.isDevelopLocal && GameData.ip == "82.157.236.253")
         {
         }
      }
      
      private function checkOnlyShowRecord() : void
      {
         if(GameData.onlyShowRecord)
         {
            this.hides(["btn_start","ani_start","zm5Icon","btn_gift"]);
         }
      }
      
      private function addVersion() : void
      {
         var _loc1_:String = ItemVoManager.getIns().getConfigVoById(1,"Notice").ver;
         createTextField(5,560,100,20,"left",20,16777215,true,0,_loc1_);
      }
      
      private function addBackground() : void
      {
         var _loc1_:MovieClip = null;
         var _loc4_:AssetManager = AssetManager.getIns();
         var _loc3_:AssetItem = _loc4_.getAssetByName("gameEnterBg");
         var _loc2_:Bitmap = _loc3_.bitmap;
         if(_loc2_)
         {
            mainPanel.gameEnterBg.addChild(_loc2_);
         }
         else
         {
            _loc1_ = _loc3_.loaderInfo.loader.content as MovieClip;
            mainPanel.gameEnterBg.addChild(_loc1_);
         }
         Unify.imageGray(this);
         var _loc5_:ResourceVO = ResourceManager.getIns().getResourceByID(CommonConfig.noticeIcon);
         AssetManager.getIns().loadAsset(AssetsURL.getNoticeUrl(_loc5_.normal),"pic",onComplete);
      }
      
      private function onComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         _loc2_.bitmap.y = 590 - _loc2_.bitmap.height >> 1;
         _loc2_.bitmap.x = 10;
         mainPanel.gameEnterBg.addChild(_loc2_.bitmap);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

