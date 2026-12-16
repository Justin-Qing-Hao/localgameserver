package localfix
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.net.URLRequest;
   import flash.system.LoaderContext;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   
   public final class ResourceLifecycle
   {
      
      private static const FAILURE_NAME:String = "__localResourceFailure";
      
      private static var decoders:Dictionary = new Dictionary(true);
      
      private static var pictures:Dictionary = new Dictionary(true);
      
      public function ResourceLifecycle()
      {
         super();
      }
      
      public static function copyBytes(bytes:ByteArray) : ByteArray
      {
         if(!bytes || bytes.length == 0)
         {
            throw new Error("资源字节为空");
         }
         var copy:ByteArray = new ByteArray();
         var position:uint = bytes.position;
         try
         {
            bytes.position = 0;
            bytes.readBytes(copy,0,bytes.length);
         }
         finally
         {
            bytes.position = position;
         }
         copy.position = 0;
         return copy;
      }
      
      public static function usable(cached:Object, request:Object) : Boolean
      {
         if(!cached || cached.isRemove || !cached.isReady || cached.type != request.type)
         {
            return false;
         }
         try
         {
            if(cached.type == "bytes")
            {
               return cached.data is ByteArray && ByteArray(cached.data).length > 0;
            }
            if(cached.type == "pic")
            {
               return cached.bitmap && cached.bitmap.bitmapData && cached.bitmap.bitmapData.width > 0;
            }
            return true;
         }
         catch(failure:Error)
         {
            var _loc7_:Boolean = false;
         }
         return _loc7_;
      }
      
      public static function error(value:*) : IOErrorEvent
      {
         var text:String = value is Error ? Error(value).message : String(value);
         trace("[local-resource] " + text);
         return new IOErrorEvent("ioError",false,false,text);
      }
      
      public static function invoke(callback:Function, args:Array, item:Object = null) : void
      {
         try
         {
            if(callback != null)
            {
               callback.apply(null,args);
            }
         }
         catch(failure:Error)
         {
            StageTrace.error("ResourceLifecycle.invoke",failure,item);
            error(failure);
         }
         finally
         {
            if(item)
            {
               item.onCompleteFunc = null;
               item.onProgressFunc = null;
               item.onIoError = null;
            }
         }
      }
      
      public static function cancelDecoder(owner:Object) : void
      {
         var state:Object = decoders[owner];
         if(!state)
         {
            return;
         }
         delete decoders[owner];
         state.clean();
         try
         {
            Loader(state.loader).close();
         }
         catch(ignored:Error)
         {
         }
      }
      
      private static function watch(owner:Object, loader:Loader, complete:Function, failed:Function) : Object
      {
         var state:Object;
         var info:LoaderInfo;
         var ok:Function;
         var bad:Function;
         var timeout:Function;
         var progress:Function;
         var lastLoaded:Number;
         var clean:Function;
         var finish:Function;
         cancelDecoder(owner);
         state = {
            "loader":loader,
            "timer":0,
            "clean":null
         };
         info = loader.contentLoaderInfo;
         lastLoaded = -1;
         clean = function():void
         {
            clearTimeout(uint(state.timer));
            info.removeEventListener("complete",ok);
            info.removeEventListener("ioError",bad);
            info.removeEventListener("securityError",bad);
            info.removeEventListener("progress",progress);
         };
         finish = function(success:Boolean, event:Event):void
         {
            if(decoders[owner] !== state)
            {
               return;
            }
            delete decoders[owner];
            clean();
            if(success)
            {
               try
               {
                  complete(event);
               }
               catch(failure:Error)
               {
                  failed(error(failure));
               }
            }
            else
            {
               try
               {
                  loader.close();
               }
               catch(ignored:Error)
               {
               }
               failed(error(event));
            }
         };
         ok = function(event:Event):void
         {
            finish(true,event);
         };
         bad = function(event:Event):void
         {
            finish(false,event);
         };
         timeout = function():void
         {
            finish(false,error("资源解码超时"));
         };
         progress = function(event:ProgressEvent):void
         {
            if(event.bytesLoaded <= lastLoaded)
            {
               return;
            }
            lastLoaded = event.bytesLoaded;
            clearTimeout(uint(state.timer));
            state.timer = setTimeout(timeout,30000);
         };
         state.clean = clean;
         decoders[owner] = state;
         info.addEventListener("complete",ok);
         info.addEventListener("ioError",bad);
         info.addEventListener("securityError",bad);
         info.addEventListener("progress",progress);
         state.timer = setTimeout(timeout,30000);
         return state;
      }
      
      public static function decode(owner:Object, loader:Loader, bytes:ByteArray, complete:Function, failed:Function) : void
      {
         var state:Object = watch(owner,loader,complete,failed);
         var context:LoaderContext = new LoaderContext();
         context.allowCodeImport = true;
         try
         {
            loader.loadBytes(bytes,context);
         }
         catch(failure:Error)
         {
            if(decoders[owner] === state)
            {
               delete decoders[owner];
            }
            state.clean();
            throw failure;
         }
         finally
         {
            if(bytes)
            {
               bytes.clear();
            }
         }
      }
      
      public static function pure(owner:Object, loader:Loader, url:String, complete:Function, failed:Function) : void
      {
         var state:Object = watch(owner,loader,complete,failed);
         try
         {
            loader.load(new URLRequest(url));
         }
         catch(failure:Error)
         {
            if(decoders[owner] === state)
            {
               delete decoders[owner];
            }
            state.clean();
            throw failure;
         }
      }
      
      private static function removeFailure(owner:DisplayObjectContainer) : void
      {
         var prior:DisplayObject = owner.getChildByName("__localResourceFailure");
         if(prior)
         {
            owner.removeChild(prior);
         }
      }
      
      public static function cancelPicture(owner:Object) : void
      {
         var state:Object = pictures[owner];
         if(state)
         {
            state.active = false;
            state.clean();
         }
         delete pictures[owner];
         if(owner is DisplayObjectContainer)
         {
            removeFailure(DisplayObjectContainer(owner));
         }
      }
      
      private static function showFailure(owner:DisplayObjectContainer, remove:Function, text:String) : void
      {
         removeFailure(owner);
         try
         {
            if(remove != null)
            {
               remove();
            }
         }
         catch(ignored:Error)
         {
         }
         var badge:Sprite = new Sprite();
         badge.name = "__localResourceFailure";
         badge.mouseEnabled = badge.mouseChildren = false;
         badge.graphics.lineStyle(1,10059098);
         badge.graphics.beginFill(3354411,0.85);
         badge.graphics.drawRoundRect(0,0,50,50,5,5);
         badge.graphics.endFill();
         var label:TextField = new TextField();
         label.defaultTextFormat = new TextFormat("Microsoft YaHei",11,14207156,false,null,null,null,null,"center");
         label.width = 50;
         label.height = 38;
         label.y = 8;
         label.text = "资源\n不可用";
         label.mouseEnabled = false;
         badge.addChild(label);
         owner.addChild(badge);
         owner.dispatchEvent(new Event("resourceError"));
      }
      
      public static function picture(owner:Object, manager:Object, url:String, complete:Function, remove:Function) : void
      {
         var state:Object;
         var removed:Function;
         var current:Function;
         var fail:Function;
         var ready:Function;
         cancelPicture(owner);
         state = {
            "active":true,
            "clean":null
         };
         pictures[owner] = state;
         removed = function(event:Event):void
         {
            if(event.target === owner)
            {
               cancelPicture(owner);
            }
         };
         state.clean = function():void
         {
            owner.removeEventListener("removedFromStage",removed);
         };
         owner.addEventListener("removedFromStage",removed);
         current = function():Boolean
         {
            return state.active && pictures[owner] === state;
         };
         fail = function(value:*):void
         {
            setTimeout(function():void
            {
               if(!current())
               {
                  return;
               }
               state.active = false;
               state.clean();
               delete pictures[owner];
               error("图片不可用: " + url + " / " + value);
               if(owner is DisplayObjectContainer)
               {
                  showFailure(DisplayObjectContainer(owner),remove,String(value));
               }
            },0);
         };
         ready = function(... args):void
         {
            if(!current())
            {
               return;
            }
            try
            {
               complete.apply(null,args);
               if(Boolean(current()))
               {
                  state.active = false;
                  state.clean();
                  delete pictures[owner];
               }
            }
            catch(failure:Error)
            {
               fail(failure);
            }
         };
         try
         {
            manager.loadAsset(url,"pic",ready,null,0,0,null,fail);
         }
         catch(failure:Error)
         {
            fail(failure);
         }
      }
   }
}

