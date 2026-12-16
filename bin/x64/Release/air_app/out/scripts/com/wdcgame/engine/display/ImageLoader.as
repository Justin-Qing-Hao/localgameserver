package com.wdcgame.engine.display
{
   import com.wdcgame.engine.textures.Texture;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import flash.display.Bitmap;
   import flash.display.Loader;
   import flash.events.Event;
   
   public class ImageLoader extends Image
   {
      
      private var _callBackFunc:Function;
      
      private var backup:String;
      
      private var loader:Loader;
      
      public function ImageLoader(param1:String, param2:Function = null, param3:String = null)
      {
         this.backup = param3;
         this._callBackFunc = param2;
         super(null);
         if(param1)
         {
            AssetManager.getIns().loadAsset(param1,"pic",onLoadC,null,0,0,null,onIoerror);
         }
      }
      
      protected function onloaderC(param1:Event) : void
      {
         var _loc3_:Bitmap = loader.content as Bitmap;
         var _loc2_:Texture = new Texture(_loc3_.bitmapData);
         onGetTexture(_loc2_);
         this.initDisplay(_loc2_);
         if(_callBackFunc != null)
         {
            _callBackFunc.call(null);
         }
         this.smoothing = true;
      }
      
      private function onIoerror(param1:String) : void
      {
         onIoerror;
         if(this.backup)
         {
            AssetManager.getIns().loadAsset(this.backup,"pic",onLoadC,null,0,0,null);
         }
      }
      
      private function onLoadC(... rest) : void
      {
         var _loc3_:AssetItem = rest[0];
         AssetManager.getIns().addBattle(_loc3_);
         var _loc2_:Texture = new Texture(_loc3_.bitmap.bitmapData);
         onGetTexture(_loc2_);
         this.initDisplay(_loc2_);
         if(_callBackFunc != null)
         {
            _callBackFunc.call(null);
         }
         this.smoothing = true;
      }
      
      protected function onGetTexture(param1:Texture) : void
      {
      }
   }
}

