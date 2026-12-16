package modules.utils
{
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import flash.display.Bitmap;
   import models.GameData;
   
   public class ManHead extends IconLoad
   {
      
      private var _size:Number = 50;
      
      public function ManHead()
      {
         super();
      }
      
      public static function getManHeadUrl(param1:Number, param2:int = 1) : String
      {
         var _loc4_:Array = ["small","middle","big"];
         return "http://a.img4399.com/" + param1 + "/" + _loc4_[param2];
      }
      
      override public function load(param1:String, param2:int = 0, param3:int = 0, param4:Number = 1, param5:Number = 1) : void
      {
         this.url = param1;
         removeIcon();
         if(GameData.isRelease)
         {
            AssetManager.getIns().loadAsset(param1,"pic",onComplete);
         }
         else
         {
            icon = MaterialManager.getIns().getBitmap("load_prop_icon");
            icon.x = param2;
            icon.y = param3;
            icon.scaleX = param4;
            icon.scaleY = param5;
            addIcon();
         }
      }
      
      public function loadLocal(param1:String, param2:int = 0, param3:int = 0, param4:Number = 1, param5:Number = 1) : void
      {
         this.url = param1;
         removeIcon();
         AssetManager.getIns().loadAsset(param1,"pic",onComplete);
      }
      
      override protected function onComplete(... rest) : void
      {
         removeIcon();
         var _loc2_:AssetItem = rest[0];
         icon = new Bitmap();
         icon.bitmapData = _loc2_.bitmap.bitmapData.clone();
         addIcon();
      }
      
      private function setIconSize() : void
      {
         icon.width = icon.height = _size;
      }
      
      override protected function addIcon() : void
      {
         icon.x = icon.y = 0;
         icon.scaleX = icon.scaleY = 1;
         icon.smoothing = true;
         this.addChildAt(icon,0);
         this.newDispatchEvent("complete");
         setIconSize();
      }
      
      public function get size() : Number
      {
         return _size;
      }
      
      public function set size(param1:Number) : void
      {
         _size = param1;
      }
   }
}

