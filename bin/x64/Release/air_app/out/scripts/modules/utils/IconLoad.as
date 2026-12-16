package modules.utils
{
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.ywxgame.face.IClear;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import localfix.ResourceLifecycle;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicSprite;
   import modules.utils.prop.PropList;
   
   public class IconLoad extends BasicSprite implements IClear
   {
      
      protected var icon:Bitmap;
      
      protected var url:String;
      
      protected var linkName:String = "";
      
      protected var type:String = "";
      
      public var isCenter:Boolean = false;
      
      public function IconLoad(param1:Sprite = null)
      {
         super();
         if(param1)
         {
            param1.addChild(this);
         }
      }
      
      public function load(param1:String, param2:int = 0, param3:int = 0, param4:Number = 1, param5:Number = 1) : void
      {
         this.url = param1;
         clearData();
         if(PropList.dataIcon[type + param1] == null)
         {
            icon = MaterialManager.getIns().getBitmap("load_prop_icon");
            icon.x = param2;
            icon.y = param3;
            icon.scaleX = param4;
            icon.scaleY = param5;
            this.addChild(icon);
            ResourceLifecycle.picture(this,AssetManager.getIns(),param1,this.onComplete,this.removeIcon);
         }
         else
         {
            addIcon();
         }
      }
      
      public function getIconUrl(param1:String) : String
      {
         var _loc2_:String = AssetsURL.PATH;
         this.type = type;
         return _loc2_ + "assets/icon/" + param1;
      }
      
      public function getIconUrlByType(param1:String, param2:String) : String
      {
         var _loc3_:String = AssetsURL.PATH;
         this.type = param1;
         return _loc3_ + "assets/icon/" + param1 + "/" + param2;
      }
      
      public function setIconPos(param1:Number, param2:Number) : void
      {
         icon.x = param1;
         icon.y = param2;
      }
      
      public function setAnchorPointCenter() : void
      {
         this.anchorPointX(-icon.width >> 1);
         this.anchorPointY(-icon.height >> 1);
      }
      
      public function set anchorPointX(param1:Number) : void
      {
         this.icon.x = param1;
      }
      
      public function set anchorPointY(param1:Number) : void
      {
         this.icon.x = param1;
      }
      
      public function setCenterX(param1:* = null) : void
      {
         this.x = (940 - this.width) / 2;
      }
      
      public function loadByResource(param1:int, param2:String) : void
      {
         var _loc3_:ResourceVO = ItemVoManager.getIns().getResourceVo(param1);
         if(_loc3_)
         {
            load(getIconUrl(_loc3_[param2]));
         }
         else
         {
            CreateComponent.createAutoWarnBar("资源表缺少id:" + param1);
         }
      }
      
      protected function onComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         _loc2_.bitmap.smoothing = true;
         if(url == _loc2_.url)
         {
            PropList.dataIcon[type + _loc2_.url] = _loc2_.bitmap.bitmapData.clone();
            addIcon();
         }
      }
      
      protected function removeIcon() : void
      {
         if(icon)
         {
            if(this.contains(icon))
            {
               icon.bitmapData.dispose();
               this.removeChild(icon);
            }
            icon = null;
         }
      }
      
      protected function addIcon() : void
      {
         removeIcon();
         icon = PropList.getCloneIcon(type + url);
         icon.x = icon.y = 0;
         icon.scaleX = icon.scaleY = 1;
         icon.smoothing = true;
         this.addChildAt(icon,0);
         this.newDispatchEvent("complete");
         if(isCenter)
         {
            icon.x = icon.width / -2;
            icon.y = icon.height / -2;
         }
      }
      
      public function addCartoon(param1:String, param2:String = "") : void
      {
         param1 = AssetsURL.getCartoonUrl(param1);
         this.linkName = param2;
         AssetManager.getIns().loadAsset(param1,"swf",onLoadComplete);
      }
      
      private function onLoadComplete(... rest) : void
      {
         var _loc2_:MovieClip = null;
         var _loc4_:Class = null;
         if(!this.parent)
         {
            return;
         }
         var _loc3_:AssetItem = rest[0];
         if(this.linkName == "")
         {
            _loc2_ = _loc3_.loaderInfo.loader.content as MovieClip;
         }
         else
         {
            _loc4_ = _loc3_.loaderInfo.applicationDomain.getDefinition(this.linkName) as Class;
            _loc2_ = new _loc4_();
         }
         this.addChild(_loc2_);
      }
      
      public function clearData() : void
      {
         ResourceLifecycle.cancelPicture(this);
         removeIcon();
      }
      
      public function addLoadAnimation(param1:int, param2:int, param3:Number = 1) : void
      {
         icon = MaterialManager.getIns().getBitmap("load_prop_icon");
         icon.smoothing = true;
         icon.scaleX = icon.scaleY = param3;
         icon.x = -icon.width / 2;
         icon.y = -icon.height / 2;
         this.addChild(icon);
         this.x = param1;
         this.y = param2;
      }
      
      override public function dispose() : void
      {
         ResourceLifecycle.cancelPicture(this);
         removeIcon();
         url = null;
         super.dispose();
      }
   }
}

