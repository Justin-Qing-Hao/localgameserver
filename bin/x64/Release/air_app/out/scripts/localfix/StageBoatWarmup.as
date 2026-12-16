package localfix
{
   import flash.display.DisplayObject;
   import flash.utils.Dictionary;
   import flash.utils.clearInterval;
   import flash.utils.getDefinitionByName;
   import flash.utils.getTimer;
   import flash.utils.setInterval;
   
   public final class StageBoatWarmup
   {
      
      private static var latest:Object;
      
      private static const MAX_WAIT_MS:int = 5000;
      
      private static var states:Dictionary = new Dictionary(true);
      
      public function StageBoatWarmup()
      {
         super();
      }
      
      private static function type(name:String) : Object
      {
         return getDefinitionByName(name);
      }
      
      private static function manager(name:String) : Object
      {
         return type(name).getIns();
      }
      
      private static function log(message:String) : void
      {
         try
         {
            manager("com.wdcgame.utils.SimpleTextLog").log("StageBoatWarmup " + message);
         }
         catch(ignored:Error)
         {
            trace(message);
         }
      }
      
      private static function applies(bp:Object) : Boolean
      {
         return bp != null && bp.Config != null && int(bp.Config.id) == 4 && !bp.isMultiplayer && !bp.isPvP && !bp.isUnionWar && !bp.isLh;
      }
      
      public static function prepare(bp:Object) : void
      {
         var item:Object = null;
         var config:Object = null;
         var url:String = null;
         var resources:Object = null;
         var resource:Object = null;
         var asset:Object = null;
         latest = bp;
         type("localfix.AppearanceWarmup").prepare(bp);
         if(!applies(bp) || states[bp] != null)
         {
            return;
         }
         var state:Object = {
            "resource":null,
            "error":null,
            "finished":false,
            "timer":0
         };
         states[bp] = state;
         try
         {
            item = manager("com.wdcgame.engine.managers.ItemModelManager").getDunItemById(1205);
            if(item == null)
            {
               throw new Error("missing boat item 1205");
            }
            config = manager("com.wdcgame.engine.managers.ResourceManager").getResourceByID(item.resourceId);
            if(config == null)
            {
               throw new Error("missing boat resource config");
            }
            url = config.getItemURL();
            resources = manager("com.wdcgame.engine.managers.ManResourceManager");
            resource = resources.getResourceByURL(url);
            if(resource == null)
            {
               asset = manager("com.wdcgame.net.AssetManager").getAsset(url);
               if(asset == null || asset.data == null)
               {
                  throw new Error("missing boat cache: " + url);
               }
               resources.BuildManResourceVOByLoad(url,asset.data,int(config.resourceType),null);
               resource = resources.getResourceByURL(url);
            }
            if(resource == null || resource.Deleted)
            {
               throw new Error("boat resource unavailable: " + url);
            }
            state.resource = resource;
            if(!resource.isReady && !resource.handing)
            {
               resource.execute();
            }
         }
         catch(err:Error)
         {
            state.error = err.message;
            log("prepare failed: " + err.message);
         }
      }
      
      public static function finish(bp:Object, facade:Object, urlsForSkills:Function = null) : void
      {
         var state:Object;
         var started:int;
         var check:Function;
         if(!applies(bp))
         {
            type("localfix.AppearanceWarmup").finish(bp,facade,urlsForSkills);
            return;
         }
         if(states[bp] == null)
         {
            prepare(bp);
         }
         state = states[bp];
         if(state.finished || state.timer)
         {
            return;
         }
         started = getTimer();
         check = function():void
         {
            if(latest !== bp)
            {
               stop(state);
               return;
            }
            var ready:Boolean = state.resource != null && !state.resource.Deleted && state.resource.isReady;
            if(!ready && state.error == null && getTimer() - started < 5000)
            {
               return;
            }
            stop(state);
            if(ready)
            {
               log("boat ready " + (getTimer() - started) + " ms");
               type("localfix.AppearanceWarmup").finish(bp,facade,urlsForSkills);
            }
            else
            {
               fail(facade,state.error == null ? "boat parse timeout" : String(state.error));
            }
         };
         check();
         if(!state.finished && latest === bp)
         {
            state.timer = setInterval(check,25);
         }
      }
      
      private static function stop(state:Object) : void
      {
         if(state.timer)
         {
            clearInterval(state.timer);
         }
         state.timer = 0;
         state.finished = true;
      }
      
      private static function fail(facade:Object, reason:String) : void
      {
         var warning:DisplayObject = null;
         var gameStage:Object = null;
         log("entry cancelled: " + reason);
         facade.sendNotification("cmdGoToTown",manager("models.managers.UserModelManager").getLastEnterTown());
         facade.sendNotification("nfLoadingAssetscomplete");
         try
         {
            warning = type("modules.utils.CreateComponent").createTopAutoWarnBar("护城弱水船只资源未就绪，请重新进入关卡。",6);
            gameStage = type("models.GameData").stage;
            if(warning && gameStage)
            {
               gameStage.addChild(warning);
            }
         }
         catch(ignored:Error)
         {
         }
         try
         {
            type("com.ywxgame.models.manager.EventManager").emit("event_enter_battle_error");
         }
         catch(ignoredEvent:Error)
         {
         }
      }
   }
}

