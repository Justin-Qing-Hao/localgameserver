package localfix
{
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.utils.Dictionary;
   import flash.utils.clearInterval;
   import flash.utils.getDefinitionByName;
   import flash.utils.getTimer;
   import flash.utils.setInterval;
   
   public final class AppearanceWarmup
   {
      
      private static var latest:Object;
      
      private static const MAX_WAIT_MS:int = 5000;
      
      private static var states:Dictionary = new Dictionary(true);
      
      public function AppearanceWarmup()
      {
         super();
      }
      
      private static function klass(name:String) : Object
      {
         return getDefinitionByName(name);
      }
      
      private static function manager(name:String) : Object
      {
         return klass(name).getIns();
      }
      
      private static function log(message:String) : void
      {
         try
         {
            manager("com.wdcgame.utils.SimpleTextLog").log("AppearanceWarmup " + message);
         }
         catch(ignored:Error)
         {
            trace("AppearanceWarmup " + message);
         }
      }
      
      public static function add(bp:Object, bundle:Object) : void
      {
         var state:Object;
         var user:Object;
         var users:Object = null;
         var model:Object = null;
         var selected:Object = null;
         var title:Object = null;
         latest = bp;
         if(!bp || bp.isPvP || bp.isUnionWar || bp.isLh)
         {
            return;
         }
         state = {
            "resources":[],
            "seen":{},
            "prepared":false,
            "finished":false,
            "timer":0
         };
         states[bp] = state;
         try
         {
            users = bp.users;
            for each(user in users)
            {
               if(!(!user || user.isNotJoinBattle || user.isPetPk))
               {
                  model = klass("models.managers.ModelManager");
                  selected = manager("models.managers.UserModelManager").getCurrPlayerEquipIds(user);
                  addResource(state,bundle,int(model.getRoleDefaultResourceId(user.charId)));
                  addResource(state,bundle,int(selected.yrid1));
                  addResource(state,bundle,int(selected.mrid1));
                  addResource(state,bundle,int(selected.wrid1));
                  if(Number(selected.wing1) > -1)
                  {
                     addResource(state,bundle,int(model.getWingResourceId(user.charId,selected.wing1,selected.wingFaceId)));
                  }
                  title = manager("com.wdcgame.engine.managers.ResourceManager").getTitleResourceByUserVo(user);
                  if(title)
                  {
                     addUrl(state,bundle,title.getIcon1Url(),"pic",0);
                  }
               }
            }
         }
         catch(err:Error)
         {
            log("collect: " + err.message);
         }
      }
      
      private static function addResource(state:Object, bundle:Object, id:int) : void
      {
         if(id < 0)
         {
            return;
         }
         var res:Object = manager("com.wdcgame.engine.managers.ResourceManager").getResourceByID(id);
         if(res)
         {
            addUrl(state,bundle,res.getManNormalURL(),"bytes",int(res.resourceType));
         }
      }
      
      private static function addUrl(state:Object, bundle:Object, url:String, kind:String, type:int) : void
      {
         if(!url || state.seen[url])
         {
            return;
         }
         state.seen[url] = true;
         bundle.Add(url,kind);
         if(kind == "bytes")
         {
            state.resources.push({
               "url":url,
               "type":type,
               "resource":null
            });
         }
      }
      
      public static function prepare(bp:Object) : void
      {
         var assets:Object;
         var resources:Object;
         var item:Object;
         var res:Object = null;
         var asset:Object = null;
         var state:Object = states[bp];
         if(!state || state.prepared)
         {
            return;
         }
         state.prepared = true;
         state.started = getTimer();
         assets = manager("com.wdcgame.net.AssetManager");
         resources = manager("com.wdcgame.engine.managers.ManResourceManager");
         for each(item in state.resources)
         {
            try
            {
               res = resources.getResourceByURL(item.url);
               if(!res)
               {
                  asset = assets.getAsset(item.url);
                  if(!asset || !asset.data)
                  {
                     log("missing cache: " + item.url);
                     continue;
                  }
                  resources.BuildManResourceVOByLoad(item.url,asset.data,item.type,null);
                  res = resources.getResourceByURL(item.url);
               }
               item.resource = res;
               if(res && !res.isReady && !res.handing && !res.Deleted)
               {
                  res.execute();
               }
            }
            catch(err:Error)
            {
               StageTrace.error("AppearanceWarmup.prepare",err,item);
               log("prepare " + item.url + ": " + err.message);
            }
         }
      }
      
      private static function preparePlayerSkills(bp:Object, state:Object, urlsForSkills:Function) : void
      {
         var resources:Object;
         var user:Object;
         var url:String;
         var urls:Array = null;
         var res:Object = null;
         if(urlsForSkills == null)
         {
            return;
         }
         resources = manager("com.wdcgame.engine.managers.ManResourceManager");
         for each(user in bp.users)
         {
            if(!(!user || user.isNotJoinBattle || user.isPetPk))
            {
               try
               {
                  urls = [klass("models.managers.ModelManager").getManBattleUrl(user.charId)];
                  if(user.configVo && user.configVo.skills)
                  {
                     urls = urls.concat(urlsForSkills(user.configVo.skills)[0]);
                  }
                  for each(url in urls)
                  {
                     if(!(!url || state.seen[url]))
                     {
                        res = resources.getResourceByURL(url);
                        if(res)
                        {
                           state.seen[url] = true;
                           state.resources.push({
                              "url":url,
                              "resource":res
                           });
                           if(!res.isReady && !res.handing && !res.Deleted)
                           {
                              res.execute();
                           }
                        }
                     }
                  }
               }
               catch(err:Error)
               {
                  StageTrace.error("AppearanceWarmup.preparePlayerSkills",err,{
                     "url":url,
                     "resource":res
                  });
                  log("player skills: " + err.message);
               }
            }
         }
      }
      
      private static function z_ping(tag:String) : void
      {
         try
         {
            new URLLoader().load(new URLRequest("http://127.0.0.1:8000/__zm5aw/" + tag));
         }
         catch(ignored:*)
         {
         }
      }
      
      public static function finish(bp:Object, facade:Object, urlsForSkills:Function = null) : void
      {
         var check:Function;
         var state:Object = states[bp];
         z_ping("FIN_ENTER_T" + (state ? state.resources.length : -1));
         z_ping("FIN_DIRECT_SEND");
         try
         {
            facade.sendNotification("cmdCreateBattleServer",bp);
            z_ping("FIN_DIRECT_SENT");
         }
         catch(zerr:*)
         {
            z_ping("FIN_DIRECT_ERR_" + encodeURIComponent(String(zerr).slice(0,40)));
         }
      }
   }
}

