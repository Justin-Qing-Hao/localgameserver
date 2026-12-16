package viewers
{
   import com.wdcgame.bitmap.BitmapUtils;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.SceneConfigVO;
   import com.wdcgame.engine.model.proxy.SceneProxy;
   import com.wdcgame.frame.MediatorBase;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.utils.Debug;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.GameData;
   import models.constants.Const;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.vo.TownParam;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import viewers.component.ProgressBarFlash;
   import viewers.component.ProgressBarFlashMediator;
   import viewers.component.SmallLoading;
   
   public class AppMediator extends Mediator
   {
      
      public static const NAME:String = "AppMediator";
      
      private var _game:Game;
      
      private var _uilayer:Sprite;
      
      private var _gameLayer:Sprite;
      
      private var _topLayer:Sprite;
      
      private var _loadingLayer:Sprite;
      
      private var _tipLayer:Sprite;
      
      public function AppMediator(param1:String, param2:Object = null)
      {
         super("AppMediator",param2);
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         createLayer();
      }
      
      private function createLayer() : void
      {
         var _loc2_:Sprite = null;
         var _loc1_:Bitmap = null;
         _gameLayer = new Sprite();
         viewComponent.addChild(_gameLayer);
         _uilayer = new Sprite();
         viewComponent.addChild(_uilayer);
         _topLayer = new Sprite();
         viewComponent.addChild(_topLayer);
         _tipLayer = new Sprite();
         viewComponent.addChild(_tipLayer);
         _tipLayer.addChild(CreateComponent.moduleTopLayer);
         _loadingLayer = new Sprite();
         viewComponent.addChild(_loadingLayer);
         facade.registerMediator(new MediatorBase("GameLayer",_gameLayer));
         facade.registerMediator(new MediatorBase("uilayer",_uilayer));
         facade.registerMediator(new MediatorBase("topLayer",_topLayer));
         facade.registerMediator(new MediatorBase("loadingLayer",_loadingLayer));
         if(GameData.isRelease || GameData.isDevelopAPI)
         {
            _loc2_ = new Sprite();
            this.viewComponent.addChild(_loc2_);
            _loc1_ = BitmapUtils.createBlackBitmap();
            _loc1_.width = 2000;
            _loc1_.height = 500;
            _loc1_.x = 940 / 2 - _loc1_.width / 2;
            _loc1_.y = -500;
            _loc2_.addChild(_loc1_);
            _loc1_ = BitmapUtils.createBlackBitmap();
            _loc1_.width = 2000;
            _loc1_.height = 500;
            _loc1_.x = 940 / 2 - _loc1_.width / 2;
            _loc1_.y = 590;
            _loc2_.addChild(_loc1_);
            _loc1_ = BitmapUtils.createBlackBitmap();
            _loc1_.width = 600;
            _loc1_.height = 590;
            _loc1_.x = -_loc1_.width;
            _loc1_.y = 0;
            _loc2_.addChild(_loc1_);
            _loc1_ = BitmapUtils.createBlackBitmap();
            _loc1_.width = 600;
            _loc1_.height = 590;
            _loc1_.x = 940;
            _loc1_.y = 0;
            _loc2_.addChild(_loc1_);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfGameResourceLoadComplete","nfLoadBundleAssetsComplete",Const.NF_START_GAME,Const.NF_SHOW_LOADING_WAIT,Const.NF_HIDE_LOADING_WAIT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "nfGameResourceLoadComplete":
               loadGameResourceOK(param1.getBody);
               break;
            case "nfLoadBundleAssetsComplete":
               loadPreloadAssetsOk(param1.getBody());
               break;
            case Const.NF_START_GAME:
               startGame(param1.getBody());
               break;
            case Const.NF_SHOW_LOADING_WAIT:
               showLoadingWait(param1.getBody());
               break;
            case Const.NF_HIDE_LOADING_WAIT:
               hideLoadingWait(param1.getBody());
         }
      }
      
      private function showLoadingWait(param1:Object) : void
      {
         var _loc2_:SmallLoading = new SmallLoading();
         _loc2_.name = Const.NF_SHOW_LOADING_WAIT;
         _topLayer.addChild(_loc2_);
      }
      
      private function hideLoadingWait(param1:Object) : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:int = 0;
         while(_loc3_ < _topLayer.numChildren)
         {
            _loc2_ = _topLayer.getChildAt(_loc3_);
            if(_loc2_ && _loc2_.name == Const.NF_SHOW_LOADING_WAIT)
            {
               _topLayer.removeChild(_loc2_);
               break;
            }
            _loc3_++;
         }
      }
      
      private function loadGameResourceOK(param1:*) : void
      {
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("preload"),"swf",onc1);
      }
      
      private function onc1(... rest) : void
      {
         var _loc4_:AssetItem = rest[0];
         var _loc2_:Class = _loc4_.loaderInfo.applicationDomain.getDefinition("asset_loading") as Class;
         var _loc5_:MovieClip = new _loc2_();
         _loc5_.x = GameData.STAGE_WIDTH / 2;
         _loc5_.y = GameData.STAGE_HEIGHT / 2;
         var _loc3_:ProgressBarFlash = new ProgressBarFlash(_loc5_);
         facade.registerMediator(new ProgressBarFlashMediator(_loc3_));
         _loadingLayer.addChild(_loc3_);
         facade.sendNotification("loadBundleAssets",ResourceManager.getIns().assetPreloads,"preload");
      }
      
      private function loadPreloadAssetsOk(param1:Object) : void
      {
         facade.sendNotification("nfLoadingAssetscomplete");
         facade.sendNotification("CMD_INIT_MODULE_DATA");
         addLoginView();
         zm5.Ready(true,false);
         facade.sendNotification("CMD_CREATE_SCENE");
         facade.sendNotification("CMD_CREATE_TOOL");
      }
      
      private function addLoginView() : void
      {
         facade.sendNotification("CMD_CREATE_MODULE",null,"gameEnter");
      }
      
      private function startGame(param1:Object) : void
      {
         if(!_game)
         {
            _game = new Game();
            _gameLayer.addChild(_game);
            facade.registerMediator(new GameMediator(_game));
            if(!GameData.isDevelopLocal)
            {
               facade.sendNotification("CMD_CREATE_GM");
            }
         }
         var _loc3_:int = UserModelManager.getIns().currentSceneId;
         var _loc2_:SceneConfigVO = SceneProxy.getConfigById(_loc3_);
         Debug.Log("townId",_loc3_);
         if(GameData.isDevelopLocal)
         {
            forceLocalTown();
            return;
         }
         if(_loc3_ == 5)
         {
            CommandModelManager.goToTown(1);
         }
         if(_loc3_ > 5 && _loc2_ && _loc2_.assetName == null)
         {
            _loc3_ = 5;
         }
         CommandModelManager.goToTown(_loc3_);
      }
      
      private function forceLocalTown() : void
      {
         var _loc1_:SceneConfigVO = new SceneConfigVO();
         _loc1_.id = 1;
         _loc1_.type = 1;
         _loc1_.assetName = "scene1";
         _loc1_.dungeonId = 0;
         var _loc2_:TownParam = new TownParam(1,0,_loc1_);
         facade.sendNotification("cmdEnterScene",{"sceneId":1});
         UserModelManager.getIns().currentSceneId = 1;
         GameData.playerIsInTown = true;
         facade.sendNotification("nfGoToTown",_loc2_);
         UserModelManager.getIns().enterTown(_loc2_);
         var _loc3_:Object = facade.retrieveMediator("gameEnter");
         if(_loc3_ && _loc3_.getViewComponent())
         {
            _loc3_.getViewComponent().visible = false;
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
      
      public function hide() : void
      {
         viewComponent.loadingBar.visible = false;
      }
      
      public function show() : void
      {
         viewComponent.loadingBar.visible = true;
      }
   }
}

