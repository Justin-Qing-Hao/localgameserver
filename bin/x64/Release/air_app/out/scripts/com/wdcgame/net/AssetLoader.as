package com.wdcgame.net
{
   import com.wdcgame.net.interfaceClass.IQueueVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.SwfParser;
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.events.Event;
   import flash.events.HTTPStatusEvent;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.clearInterval;
   import flash.utils.getTimer;
   import flash.utils.setInterval;
   import localfix.ResourceLifecycle;
   
   public class AssetLoader extends QueueServiceBase
   {
      
      public static var ID:int = 1;
      
      public static const ASSET_ITEM_READY:String = "ASSET_ITEM_READY";
      
      private var _urlLoader:URLLoader;
      
      private var _bytesLen:Array;
      
      private var byte:ByteArray;
      
      private var loader:Loader;
      
      public var name:String;
      
      private var _waitID:int;
      
      private var _lastLoadProgress:Number;
      
      private var _nowLoadProgress:Number;
      
      private var _inter:uint;
      
      private var swfLoader:Loader;
      
      public function AssetLoader()
      {
         super();
         _urlLoader = new URLLoader();
         _urlLoader.dataFormat = "binary";
         _urlLoader.addEventListener("ioError",onIoError);
         _urlLoader.addEventListener("progress",onLoadProgress);
         _urlLoader.addEventListener("complete",onUrlLoaderComplete);
         _urlLoader.addEventListener("open",onOpen);
         _urlLoader.addEventListener("securityError",onSecurityError);
         _bytesLen = [];
      }
      
      protected function onSecurityError(param1:SecurityErrorEvent) : void
      {
         ResourceLifecycle.error(param1);
         this.stopLoadCurren();
         if(this._queueList.length)
         {
            this.handleError();
         }
      }
      
      private function onOpen(param1:Event) : void
      {
         _waitID = -1;
      }
      
      private function onHTTP_RESPONSE_STATUS(param1:HTTPStatusEvent) : void
      {
      }
      
      private function onHTTP_STATUS(param1:HTTPStatusEvent) : void
      {
      }
      
      private function onUrlLoaderComplete(param1:Event) : void
      {
         var _loc2_:int;
         var _loc3_:int;
         var _loc4_:Error;
         try
         {
            if(_inter)
            {
               clearInterval(_inter);
            }
            _loc2_ = int(_urlLoader.bytesLoaded);
            _loc3_ = int(_urlLoader.bytesTotal);
            _urlLoader.close();
            onload(_urlLoader.data,_loc2_,_loc3_,AssetItem(this._queueList[0]).type);
            return;
         }
         catch(resourceError:Error)
         {
            _loc4_ = resourceError;
            this.onIoError(ResourceLifecycle.error(_loc4_));
            return;
         }
      }
      
      protected function onSwfLoadComplete(param1:Event) : void
      {
         var _loc2_:Error;
         try
         {
            if(_inter)
            {
               clearInterval(_inter);
            }
            AssetItem(this._queueList[0]).buildSwf(param1.target as LoaderInfo);
            onload(_urlLoader.data,0,0,AssetItem(this._queueList[0]).type);
            return;
         }
         catch(resourceError:Error)
         {
            _loc2_ = resourceError;
            this.onIoError(ResourceLifecycle.error(_loc2_));
            return;
         }
      }
      
      private function onload(param1:ByteArray, param2:int, param3:int, param4:String) : void
      {
         var _loc5_:Number;
         var _loc7_:SwfParser;
         var _loc6_:Array;
         var _loc9_:Error;
         try
         {
            _loc5_ = Number(NaN);
            _loc7_ = null;
            _loc6_ = null;
            if(SimpleTextLog.Close == false)
            {
               SimpleTextLog.getIns().log2("素材加载成功->","type=" + param4,AssetItem(this._queueList[0]).url,getTimer());
            }
            switch(param4)
            {
               case "swf":
                  if(param2 != param3)
                  {
                     this.onIoError(ResourceLifecycle.error("资源下载字节数不完整"));
                     return;
                  }
                  _loc5_ = getTimer();
                  _loc7_ = new SwfParser();
                  _loc7_.SwfSymbolClassParser(param1,AssetItem(this._queueList[0]).url);
                  _loc6_ = _loc7_.getSymbolClassLink();
                  AssetItem(this._queueList[0]).setClassLink(_loc6_);
                  _loc7_.destroy();
                  handTexture(param1);
                  break;
               case "sound":
                  handTexture(param1);
                  break;
               case "bytes":
                  handBytes(param1);
                  break;
               case "pic":
                  handTexture(param1);
                  break;
               case "atlas":
                  handTexture(param1);
                  break;
               case "fz":
                  handFz(param1);
                  break;
               default:
                  handleComplete();
            }
            return;
         }
         catch(resourceError:Error)
         {
            _loc9_ = resourceError;
            this.onIoError(ResourceLifecycle.error(_loc9_));
            return;
         }
      }
      
      private function onLoadProgress(param1:ProgressEvent) : void
      {
         _nowLoadProgress = param1.bytesLoaded;
         if(this._queueList[0].onProgressFunc != null)
         {
            this._queueList[0].onProgressFunc.call(null,param1.bytesLoaded / param1.bytesTotal,this._queueList.length,this._total,this._queueList[0]);
         }
      }
      
      private function onIoError(param1:IOErrorEvent) : void
      {
         ResourceLifecycle.error(param1);
         this.stopLoadCurren();
         if(this._queueList.length)
         {
            this.handleError();
         }
      }
      
      public function load(param1:Vector.<IQueueVO>) : void
      {
         this._queueList = this._queueList.concat(param1);
         _total = this._queueList.length;
         start();
      }
      
      override protected function exectue(param1:IQueueVO) : void
      {
         var _loc2_:Error;
         try
         {
            clearInterval(this._inter);
            this._inter = 0;
            if(SimpleTextLog.Close == false)
            {
               SimpleTextLog.getIns().log2("exectue.url: " + param1.url,param1.bytes,getTimer());
            }
            _bytesLen = [];
            _lastLoadProgress = -1;
            _nowLoadProgress = -1;
            if(param1.bytes)
            {
               onload(param1.bytes,1,1,AssetItem(param1).type);
               return;
            }
            if(AssetItem(param1).type == "pureSwf")
            {
               swfLoader = new Loader();
               ResourceLifecycle.pure(this,this.swfLoader,param1.url,this.onSwfLoadComplete,this.onIoError);
               return;
            }
            _urlLoader.load(new URLRequest(param1.url));
            _waitID = AssetItem(param1).id;
            if(_inter)
            {
               clearInterval(_inter);
            }
            _inter = setInterval(checkHasOpen,10000);
            return;
         }
         catch(resourceError:Error)
         {
            _loc2_ = resourceError;
            this.onIoError(ResourceLifecycle.error(_loc2_));
            return;
         }
      }
      
      private function exectue2(param1:IQueueVO, param2:String) : void
      {
         var _loc3_:Error;
         try
         {
            clearInterval(this._inter);
            this._inter = 0;
            _bytesLen = [];
            _lastLoadProgress = -1;
            _nowLoadProgress = -1;
            _urlLoader.load(new URLRequest(param2));
            _waitID = AssetItem(param1).id;
            if(_inter)
            {
               clearInterval(_inter);
            }
            _inter = setInterval(checkHasOpen,20000);
            return;
         }
         catch(resourceError:Error)
         {
            _loc3_ = resourceError;
            this.onIoError(ResourceLifecycle.error(_loc3_));
            return;
         }
      }
      
      private function checkHasOpen() : void
      {
         if(this._lastLoadProgress == this._nowLoadProgress)
         {
            this.onIoError(ResourceLifecycle.error("资源下载长时间无进度"));
            return;
         }
         this._lastLoadProgress = this._nowLoadProgress;
      }
      
      override public function showReadyItem(param1:IQueueVO) : void
      {
         if(param1.onCompleteFunc != null)
         {
            param1.onCompleteFunc.call(null,param1,this._queueList.length);
         }
      }
      
      public function get length() : uint
      {
         return this._queueList.length;
      }
      
      private function handTexture(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         _bytesLen = [];
         byte = param1;
         byte.position = 0;
         var _loc8_:ByteArray = new ByteArray();
         byte.readBytes(_loc8_,0,3);
         var _loc4_:String = "";
         _loc9_ = 0;
         while(_loc9_ < _loc8_.length)
         {
            _loc2_ = _loc8_.readByte();
            _loc4_ += String.fromCharCode(_loc2_);
            _loc9_++;
         }
         _loc8_.clear();
         if(_loc4_ == "mod")
         {
            _loc6_ = byte.readShort();
            _loc3_ = 5;
            _loc7_ = 0;
            while(_loc7_ < _loc6_)
            {
               _loc5_ = byte.readInt();
               _bytesLen.push(_loc5_);
               _loc3_ += 4;
               _loc3_ += _loc5_;
               _loc7_++;
            }
            if(byte.length != _loc3_)
            {
               this.onIoError(ResourceLifecycle.error("资源封装长度不匹配"));
               return;
            }
            parse();
         }
         else
         {
            loadTexture(byte);
         }
      }
      
      private function parse() : void
      {
         var _loc1_:ByteArray = new ByteArray();
         var _loc3_:int = _bytesLen.shift();
         var _loc2_:int = _bytesLen.shift();
         var _loc5_:ByteArray = new ByteArray();
         byte.readBytes(_loc5_,0,_loc3_);
         _loc5_.inflate();
         var _loc4_:String = _loc5_.toString();
         AssetItem(this._queueList[0]).addXml(_loc4_);
         byte.readBytes(_loc1_,0,_loc2_);
         _loc1_.inflate();
         loadTexture(_loc1_);
         _loc4_ = null;
         _loc5_.clear();
         _loc5_ = null;
         _loc1_.clear();
         _loc1_ = null;
      }
      
      private function loadTexture(param1:ByteArray) : void
      {
         this.loader = new Loader();
         ResourceLifecycle.decode(this,this.loader,param1,this.onLoaderComplete,this.onIoError);
      }
      
      private function handFz(param1:ByteArray) : void
      {
         _bytesLen = [];
         parseFz(param1);
         handleComplete();
      }
      
      private function handBytes(param1:ByteArray) : void
      {
         if(param1)
         {
            AssetItem(this._queueList[0]).data = param1;
         }
         else
         {
            AssetItem(this._queueList[0]).data = _urlLoader.data;
         }
         handleComplete();
      }
      
      private function parseFz(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc3_:ByteArray = null;
         var _loc5_:ByteArray = null;
         _loc5_ = null;
         var _loc4_:ByteArray = param1;
         var _loc6_:Object = _loc4_.readObject();
         var _loc7_:int = int(_loc6_.fn);
         var _loc2_:Object = {};
         _loc8_ = 0;
         while(_loc8_ < _loc7_)
         {
            _loc3_ = _loc4_.readObject();
            ByteArray(_loc3_).inflate();
            _loc6_ = ByteArray(_loc3_).readObject();
            _loc3_.clear();
            if(_loc6_.prefixName == "Mall.json")
            {
               AssetItem(this._queueList[0]).buildFZItem("Mall.json",{});
            }
            if(_loc6_.ver == 2)
            {
               _loc5_ = _loc6_.data;
               _loc5_.uncompress("lzma");
               AssetItem(this._queueList[0]).buildFZItem(_loc6_.prefixName,_loc5_.readObject());
               AssetItem(this._queueList[0]).buildFZItem("version",2);
               _loc5_.clear();
            }
            else
            {
               _loc5_ = _loc6_.data;
               _loc5_.uncompress();
               if(_loc6_.prefixName == "Mall")
               {
                  AssetItem(this._queueList[0]).buildFZItem("Mall",JSON.parse(_loc5_.toString()));
               }
               else
               {
                  AssetItem(this._queueList[0]).buildFZItem(_loc6_.prefixName,_loc5_.toString());
               }
            }
            _loc8_++;
         }
         param1.clear();
      }
      
      private function onLoaderComplete(param1:Event) : void
      {
         var _loc2_:Object;
         var _loc3_:String;
         var _loc4_:Error;
         try
         {
            if(!loader)
            {
               return;
            }
            param1.target.removeEventListener("complete",onLoaderComplete);
            _loc2_ = param1.target.content;
            _loc3_ = AssetItem(this._queueList[0]).type;
            AssetItem(this._queueList[0]).loader = loader;
            AssetItem(this._queueList[0]).data = _loc2_;
            if(_loc3_ == "pic")
            {
               AssetItem(this._queueList[0]).buildPic();
            }
            else if(_loc3_ == "atlas")
            {
               AssetItem(this._queueList[0]).buildTextureAltas();
            }
            else
            {
               AssetItem(this._queueList[0]).buildSwf(LoaderInfo(param1.target));
            }
            handleComplete();
            return;
         }
         catch(resourceError:Error)
         {
            _loc4_ = resourceError;
            this.onIoError(ResourceLifecycle.error(_loc4_));
            return;
         }
      }
      
      override protected function handleComplete() : void
      {
         if(_bytesLen.length > 0)
         {
            this.onIoError(ResourceLifecycle.error("资源封装仍有未解码数据"));
            return;
         }
         if(byte)
         {
            byte.clear();
            byte = null;
         }
         _bytesLen.length = 0;
         _urlLoader.data = null;
         super.handleComplete();
      }
      
      override public function showReadyItemFromSame(param1:IQueueVO, param2:IQueueVO) : void
      {
         var _loc3_:String = AssetItem(this._queueList[0]).type;
         switch(_loc3_)
         {
            case "swf":
            case "sound":
               AssetItem(param1).loaderInfo = AssetItem(param2).loaderInfo;
               break;
            case "pic":
               AssetItem(param1).bitmap = AssetItem(param2).bitmap;
         }
         AssetItem(param1).data = AssetItem(param2).data;
         AssetItem(param1).setClassLink(AssetItem(param2).classLink);
         handleSameComplete();
      }
      
      public function clearCache() : void
      {
         for each(var _loc1_:AssetItem in _list)
         {
            if(_loc1_)
            {
               _loc1_.destory();
            }
         }
         removeDestroyed();
      }
      
      public function getCache(param1:String) : AssetItem
      {
         return _list[param1];
      }
      
      public function removeDestroyed() : void
      {
         for each(var _loc1_:AssetItem in _list)
         {
            if(_loc1_.isRemove)
            {
               _list[_loc1_.url] = null;
               delete _list[_loc1_.url];
            }
         }
      }
      
      public function push(param1:AssetItem) : void
      {
         stopLoadCurren();
         add(param1);
      }
      
      public function unloadByUrl(param1:String) : void
      {
         var _loc2_:int = 0;
         if(_queueList.length > 0 && _queueList[0].url == param1)
         {
            stopLoadCurren();
            this.start();
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < _queueList.length)
            {
               if(_queueList[_loc2_].url == param1)
               {
                  _queueList.splice(_loc2_,1);
                  break;
               }
               _loc2_++;
            }
         }
      }
      
      public function stopLoadCurren() : void
      {
         clearInterval(this._inter);
         this._inter = 0;
         ResourceLifecycle.cancelDecoder(this);
         try
         {
            _urlLoader.close();
         }
         catch(error:Error)
         {
         }
         if(loader)
         {
            try
            {
               loader.close();
            }
            catch(error:Error)
            {
            }
         }
         loader = null;
         _isLoading = false;
      }
      
      public function unload() : void
      {
         clearInterval(this._inter);
         this._inter = 0;
         ResourceLifecycle.cancelDecoder(this);
         try
         {
            _urlLoader.close();
         }
         catch(error:Error)
         {
         }
         if(loader)
         {
            try
            {
               loader.close();
            }
            catch(error:Error)
            {
            }
         }
         loader = null;
         _queueList.splice(0,_queueList.length);
         _isLoading = false;
         _list = new Dictionary();
      }
      
      override protected function checkCache(param1:IQueueVO) : IQueueVO
      {
         var _loc2_:AssetItem = AssetManager.getIns().getAsset(param1.url);
         if(_loc2_ && _loc2_.isRemove == false && _loc2_.isReady)
         {
            if(ResourceLifecycle.usable(_loc2_,param1))
            {
               return _loc2_;
            }
            return null;
         }
         return null;
      }
      
      public function getAllCache() : Dictionary
      {
         return _list;
      }
   }
}

