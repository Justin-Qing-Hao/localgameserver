package modules
{
   import com.wdcgame.bitmap.BitmapUtils;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.res.ResBundle;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.vo.AssetVO;
   import flash.display.Bitmap;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   
   public class ModulesBase extends Sprite
   {
      
      private var _deleted:Boolean;
      
      protected var _ass:AssetItem;
      
      private var resBundle:ResBundle;
      
      private var _loadingBar:MovieClip;
      
      public function ModulesBase(param1:Vector.<AssetVO>, param2:DisplayObjectContainer = null, param3:Number = 0, param4:Number = 0)
      {
         super();
         if(param2)
         {
            param2.addChild(this);
            SetPostion(param3,param4);
         }
         createMask();
         loadAsset(param1);
         if(stage)
         {
            __ADDED_TO_STAGE(null);
         }
         else
         {
            addEventListener("addedToStage",__ADDED_TO_STAGE);
         }
      }
      
      public function get Deleted() : Boolean
      {
         return _deleted;
      }
      
      public function set Deleted(param1:Boolean) : void
      {
         _deleted = param1;
      }
      
      private function SetPostion(param1:Number, param2:Number) : void
      {
         x = param1;
         y = param2;
      }
      
      protected function createMask() : void
      {
         var _loc1_:Bitmap = BitmapUtils.createBlackBitmap();
         _loc1_.width = _loc1_.height = 4000;
         _loc1_.x = -2000;
         _loc1_.y = -2000;
         _loc1_.alpha = 0;
         this.addChild(_loc1_);
      }
      
      protected function loadAsset(param1:Vector.<AssetVO>) : void
      {
         var _loc4_:int = 0;
         var _loc2_:AssetItem = null;
         var _loc3_:Boolean = true;
         _loc4_ = param1.length - 1;
         while(_loc4_ >= 0)
         {
            _loc2_ = AssetManager.getIns().getAsset(param1[_loc4_].url);
            if(!(_loc2_ && _loc2_.isReady))
            {
               _loc3_ = false;
            }
            _loc4_--;
         }
         if(_loc3_)
         {
            onLoadAssetComplete([_loc2_]);
            return;
         }
         resBundle = new ResBundle(onLoadAssetComplete,null,null);
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            resBundle.AddByteToLoad(param1[_loc4_].url,null,param1[_loc4_].type);
            _loc4_++;
         }
         if(resBundle)
         {
            resBundle.onProgressFunc = onProgressFunc;
         }
         resBundle.start();
      }
      
      public function addLoadingBar() : void
      {
         var _loc2_:AssetItem = AssetManager.getIns().getAsset(ResourceManager.getIns().getAssetURLByName("preload"));
         var _loc1_:Class = _loc2_.loaderInfo.applicationDomain.getDefinition("load_moudule") as Class;
         _loadingBar = new _loc1_();
         this.addChild(_loadingBar);
         _loadingBar.txt.text = "0%";
      }
      
      private function onProgressFunc(... rest) : void
      {
         if(_loadingBar)
         {
            rest = rest[0];
            _loadingBar.txt.text = int((1 / rest[2] * rest[0] + (rest[2] - rest[1]) / rest[2]) * 100) + "%";
         }
      }
      
      private function onLoadAssetComplete(... rest) : void
      {
         if(rest[0].length == 1)
         {
            _ass = rest[0][0];
         }
         if(this.numChildren > 0)
         {
            this.removeChildAt(0);
         }
         removeLoadingBar();
         drawUI();
      }
      
      protected function removeLoadingBar() : void
      {
         if(_loadingBar && _loadingBar.parent && _loadingBar.parent.contains(_loadingBar))
         {
            _loadingBar.parent.removeChild(_loadingBar);
         }
      }
      
      protected function drawUI() : void
      {
      }
      
      private function __ADDED_TO_STAGE(param1:Event) : void
      {
         removeEventListener("addedToStage",__ADDED_TO_STAGE);
         init();
      }
      
      protected function init() : void
      {
      }
      
      public function Destroy() : void
      {
         todestroy();
      }
      
      private function todestroy() : void
      {
         Deleted = true;
         this.removeChildren();
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
      }
      
      public function sendNotification(param1:String, param2:Object = null, param3:String = null) : void
      {
         ApplicationFacade.getInstance().sendNotification(param1,param2,param3);
      }
   }
}

