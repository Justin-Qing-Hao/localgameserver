package localfix
{
   import flash.external.ExternalInterface;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.clearTimeout;
   import flash.utils.getQualifiedClassName;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   
   public final class StageTrace
   {
      
      private static const MAX_EVENTS:int = 60;
      
      private static const MAX_RESOURCE_EVENTS:int = 40;
      
      private static const MAX_BYTES:int = 4096;
      
      private static const MAX_PENDING:int = 20;
      
      private static const MAX_TRACKED:int = 256;
      
      private static var sid:uint = 0;
      
      private static var events:int = 0;
      
      private static var resourceEvents:int = 0;
      
      private static var tracked:int = 0;
      
      private static var started:int = 0;
      
      private static var zm5ErrReported:int = 0;
      
      private static var timer5:uint = 0;
      
      private static var timer15:uint = 0;
      
      private static var buildCount:int = 0;
      
      private static var metadata:Dictionary = new Dictionary(true);
      
      private static var builds:Object = {};
      
      public function StageTrace()
      {
         super();
      }
      
      public static function begin(bp:Object) : void
      {
         var config:Object;
         var generation:uint;
         try
         {
            clearTimeout(timer5);
            clearTimeout(timer15);
            var _loc4_:Number = sid + 1;
            sid = _loc4_;
            events = resourceEvents = tracked = 0;
            metadata = new Dictionary(true);
            builds = {};
            buildCount = 0;
            started = getTimer();
            config = read(bp,"Config");
            emit("stage.begin",{
               "id":read(config,"id"),
               "mapURL":clip(read(config,"mapURL"),200),
               "swfURL":clip(read(config,"swfURL"),200),
               "multiplayer":read(bp,"isMultiplayer"),
               "story":read(bp,"isNewBattle")
            });
            generation = sid;
            timer5 = setTimeout(function():void
            {
               if(generation == sid)
               {
                  snapshot("snapshot.5s");
               }
            },5000);
            timer15 = setTimeout(function():void
            {
               if(generation == sid)
               {
                  snapshot("snapshot.15s");
               }
            },15000);
         }
         catch(ignored:Error)
         {
            fallback("begin",ignored);
         }
      }
      
      public static function phase(name:String) : void
      {
         try
         {
            emit(name,{});
         }
         catch(ignored:Error)
         {
            fallback("phase",ignored);
         }
      }
      
      public static function track(resource:Object, type:int, bytes:ByteArray) : void
      {
         try
         {
            if(!sid || !resource)
            {
               return;
            }
            if(!metadata[resource])
            {
               if(tracked >= 256)
               {
                  return;
               }
               var _loc6_:int = int(tracked + 1);
               tracked = _loc6_;
            }
            metadata[resource] = {
               "type":type,
               "bytes":bytes
            };
         }
         catch(ignored:Error)
         {
            fallback("track",ignored);
         }
      }
      
      public static function resource(name:String, value:Object, type:int, bytes:ByteArray) : void
      {
         try
         {
            if(!sid || resourceEvents >= 40 || events >= 60)
            {
               return;
            }
            track(value,type,bytes);
            var _loc7_:int = int(resourceEvents + 1);
            resourceEvents = _loc7_;
            emit(name,{
               "url":clip(read(value,"Url"),220),
               "type":type,
               "ready":read(value,"isReady"),
               "handing":read(value,"handing"),
               "Deleted":read(value,"Deleted"),
               "bytesLength":(bytes ? bytes.length : -1),
               "bytesPosition":(bytes ? bytes.position : -1)
            });
         }
         catch(ignored:Error)
         {
            fallback("resource",ignored);
         }
      }
      
      public static function build(url:String, bytes:ByteArray, type:int, cached:Object) : void
      {
         var detail:Object = null;
         try
         {
            if(!sid)
            {
               return;
            }
            detail = {
               "url":clip(url,220),
               "type":type,
               "inputLength":(bytes ? bytes.length : -1),
               "inputPosition":(bytes ? bytes.position : -1),
               "cached":cached != null,
               "cachedReady":read(cached,"isReady"),
               "cachedHanding":read(cached,"handing"),
               "cachedDeleted":read(cached,"Deleted")
            };
            if(builds[url] || buildCount < 256)
            {
               if(!builds[url])
               {
                  buildCount += 1;
               }
               builds[url] = detail;
            }
            if(resourceEvents >= 40 || events >= 60)
            {
               return;
            }
            var _loc7_:int = int(resourceEvents + 1);
            resourceEvents = _loc7_;
            emit("resource.build",detail);
         }
         catch(ignored:Error)
         {
            fallback("build",ignored);
         }
      }
      
      public static function error(where:String, value:*, item:Object = null) : void
      {
         var rawText:String;
         var errProbe:URLLoader;
         var message:String = null;
         var stack:String = null;
         var url:String = null;
         var cached:Object = null;
         try
         {
            if(zm5ErrReported < 8 && sid > 0)
            {
               rawText = value is Error ? Error(value).message : String(value);
               if(rawText.indexOf("__zm5") >= 0)
               {
                  return;
               }
               var _loc6_:int = int(zm5ErrReported + 1);
               zm5ErrReported = _loc6_;
               errProbe = new URLLoader();
               errProbe.addEventListener("ioError",function(ignoredErr:*):void
               {
               });
               errProbe.load(new URLRequest("http://127.0.0.1:8000/__zm5st/" + encodeURIComponent("ERR" + zm5ErrReported + "_" + clip(where,40) + "_" + clip(value is Error ? Error(value).message : String(value),200) + "_" + clip(value is Error ? Error(value).getStackTrace() : "",200))));
            }
         }
         catch(ze:*)
         {
         }
         try
         {
            message = value is Error ? Error(value).message : clip(value,1600);
            stack = value is Error ? Error(value).getStackTrace() : "";
            url = clip(read(item,"url"),220);
            cached = read(item,"resource");
            emit("error",{
               "where":clip(where,100),
               "name":(value is Error ? Error(value).name : "event"),
               "message":clip(message,1600),
               "stack":clip(stack,2200),
               "url":url,
               "build":builds[url],
               "resourceReady":read(cached,"isReady"),
               "resourceHanding":read(cached,"handing"),
               "resourceDeleted":read(cached,"Deleted")
            });
         }
         catch(ignored:Error)
         {
            fallback("error",ignored);
         }
      }
      
      private static function snapshot(name:String) : void
      {
         var value:Object;
         var manager:Object = null;
         var assets:Object = null;
         var all:Object = null;
         var assetManager:Object = null;
         var pending:Array = null;
         var count:int = 0;
         var ready:int = 0;
         var incomplete:int = 0;
         var scanned:int = 0;
         var entry:Object = null;
         var bytes:ByteArray = null;
         var originalUrl:String = null;
         var url:String = null;
         var asset:Object = null;
         var raw:ByteArray = null;
         try
         {
            if(events >= 60)
            {
               return;
            }
            manager = definition("com.wdcgame.engine.managers.ManResourceManager");
            assets = definition("com.wdcgame.net.AssetManager");
            all = manager.getIns().getAllResource();
            assetManager = assets.getIns();
            pending = [];
            count = 0;
            ready = 0;
            incomplete = 0;
            scanned = 0;
            for each(value in all)
            {
               if(++scanned > 2000)
               {
                  break;
               }
               if(!(!value || getQualifiedClassName(value) != "com.wdcgame.engine.model::ManResourceVO"))
               {
                  if(!read(value,"Deleted"))
                  {
                     count++;
                     if(read(value,"isReady"))
                     {
                        ready++;
                     }
                     else
                     {
                        incomplete++;
                        if(pending.length < 20)
                        {
                           entry = metadata[value];
                           bytes = entry ? entry.bytes as ByteArray : null;
                           originalUrl = String(read(value,"Url"));
                           url = clip(originalUrl,220);
                           asset = assetManager.getAsset(originalUrl);
                           raw = asset ? read(asset,"data") as ByteArray : null;
                           pending.push({
                              "url":url,
                              "type":(entry ? entry.type : null),
                              "ready":read(value,"isReady"),
                              "handing":read(value,"handing"),
                              "Deleted":read(value,"Deleted"),
                              "bytesLength":(bytes ? bytes.length : -1),
                              "bytesPosition":(bytes ? bytes.position : -1),
                              "assetLength":(raw ? raw.length : -1),
                              "assetPosition":(raw ? raw.position : -1),
                              "build":builds[originalUrl]
                           });
                        }
                     }
                  }
               }
            }
            emit(name,{
               "total":count,
               "ready":ready,
               "incomplete":incomplete,
               "scanned":scanned,
               "truncatedScan":scanned > 2000,
               "resources":pending,
               "omitted":Math.max(0,incomplete - pending.length)
            });
         }
         catch(failure:Error)
         {
            error("StageTrace.snapshot",failure);
         }
      }
      
      private static function definition(name:String) : Object
      {
         return ApplicationDomain.currentDomain.getDefinition(name);
      }
      
      private static function read(value:Object, name:String) : *
      {
         var _loc5_:*;
         try
         {
            return value ? value[name] : null;
         }
         catch(ignored:Error)
         {
            _loc5_ = null;
         }
         return _loc5_;
      }
      
      private static function clip(value:*, limit:int) : String
      {
         if(value == null)
         {
            return "";
         }
         var text:String = String(value);
         return text.length > limit ? text.substr(0,limit) : text;
      }
      
      private static function byteLength(text:String) : int
      {
         var bytes:ByteArray = new ByteArray();
         bytes.writeUTFBytes(text);
         return bytes.length;
      }
      
      private static function emit(name:String, detail:Object) : void
      {
         var tag:String;
         var probe:URLLoader;
         var event:Object;
         var payload:String;
         var i:int = 0;
         if(events >= 60)
         {
            return;
         }
         var _loc5_:* = int(events + 1);
         events = _loc5_;
         try
         {
            if(sid > 0)
            {
               tag = "S" + sid + "_" + name;
               if(detail && detail.resources is Array && detail.resources.length)
               {
                  tag = tag + "_P" + String(detail.incomplete) + "_" + clip(String(read(detail.resources[0],"url")).split("/").pop(),80);
               }
               probe = new URLLoader();
               probe.addEventListener("ioError",function(ignored:*):void
               {
               });
               probe.load(new URLRequest("http://127.0.0.1:8000/__zm5st/" + encodeURIComponent(tag)));
            }
         }
         catch(ze:*)
         {
         }
         event = {
            "schema":"stage-trace-v1",
            "sid":sid,
            "seq":events,
            "ms":getTimer() - started,
            "phase":clip(name,100),
            "detail":detail
         };
         payload = JSON.stringify(event);
         i = 0;
         while(byteLength(payload) > 4096 && i < 32)
         {
            if(detail.resources is Array && detail.resources.length)
            {
               detail.resources.pop();
               var _loc4_:Object = detail;
               _loc5_ = Number(_loc4_.omitted) + 1;
               _loc4_.omitted = _loc5_;
            }
            else if(detail.stack && detail.stack.length > 64)
            {
               detail.stack = detail.stack.substr(0,int(detail.stack.length / 2));
            }
            else if(detail.message && detail.message.length > 64)
            {
               detail.message = detail.message.substr(0,int(detail.message.length / 2));
            }
            else
            {
               detail = {
                  "truncated":true,
                  "message":"diagnostic event exceeded size limit"
               };
               event.detail = detail;
            }
            payload = JSON.stringify(event);
            i++;
         }
         if(byteLength(payload) > 4096)
         {
            return;
         }
         try
         {
            if(ExternalInterface.available)
            {
               ExternalInterface.call("zm5StageDiagnostic",payload);
               return;
            }
         }
         catch(bridgeFailure:Error)
         {
         }
         trace("[StageTrace] " + payload);
      }
      
      private static function fallback(where:String, value:Error) : void
      {
         try
         {
            trace("[StageTrace internal] " + where + " " + clip(value.message,160));
         }
         catch(ignored:Error)
         {
         }
      }
   }
}

