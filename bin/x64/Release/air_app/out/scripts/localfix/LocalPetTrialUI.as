package localfix
{
   import flash.events.Event;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import flash.utils.setTimeout;
   
   public final class LocalPetTrialUI
   {
      
      private static var snapshot:Object;
      
      private static var snapshotOwner:Object;
      
      private static var snapshotRid:String;
      
      private static var busy:Boolean;
      
      private static var launch:Object;
      
      private static var views:Dictionary = new Dictionary(true);
      
      private static var layouts:Dictionary = new Dictionary(true);
      
      public function LocalPetTrialUI()
      {
         super();
      }
      
      private static function cls(n:String) : Object
      {
         return getDefinitionByName(n);
      }
      
      public static function isLocal() : Boolean
      {
         return Boolean(cls("models.GameData").isDevelopLocal);
      }
      
      private static function owner() : Object
      {
         return cls("models.managers.UserModelManager").getIns().playerUserVo1;
      }
      
      private static function rid() : String
      {
         return String(cls("modules.utils.Unify").rid);
      }
      
      private static function manager() : Object
      {
         return cls("com.ywxgame.models.manager.PetTowerManager").getIns();
      }
      
      private static function battle() : Object
      {
         return cls("com.wdcgame.engine.core.GameFrame").battleModelManager.levelInfo;
      }
      
      private static function warn(s:String) : void
      {
         cls("modules.utils.CreateComponent").createAutoWarnBar(s);
      }
      
      private static function same(o:Object, r:String) : Boolean
      {
         return owner() === o && rid() == r;
      }
      
      private static function ready() : Boolean
      {
         return snapshot && same(snapshotOwner,snapshotRid);
      }
      
      private static function notify(n:String, v:Object = null, t:String = null) : void
      {
         cls("com.wdcgame.frame.ApplicationFacade").getInstance().sendNotification(n,v,t);
      }
      
      private static function metadata(q:Object) : Object
      {
         if(!q)
         {
            q = {};
         }
         if(ready())
         {
            q.localOwner = snapshot.localPetTrial.owner;
            q.localToken = snapshot.localPetTrial.token;
            q.localConfig = snapshot.localPetTrial.config;
            q.localDay = snapshot.localPetTrial.day;
         }
         return q;
      }
      
      private static function restoreFlags() : void
      {
         var p:Object = null;
         if(!ready())
         {
            return;
         }
         var iterator:Object = cls("com.ywxgame.models.manager.PetHorseManager").getIns().iterator;
         iterator.reset();
         while(iterator.hasNext())
         {
            p = iterator.next();
            if(p && p.petItemVo)
            {
               p.petItemVo.isPTTeam = false;
            }
         }
         manager().updateTeam({"pets":snapshot.petDungeonTeam});
      }
      
      private static function currencies(r:Object) : void
      {
         var st:Object = r ? r.petDungeonSetting : null;
         if(!st)
         {
            return;
         }
         var p:Object = cls("models.managers.UserModelManager").getIns().getCurretPlayerInfo();
         if(p)
         {
            p.trialStone = Number(st.trialStone);
            if("lingyu" in p)
            {
               p.lingyu = Number(st.lingyu);
            }
         }
      }
      
      public static function settingInput(r:Object) : Object
      {
         if(!isLocal() || !r || !r.petDungeonSetting)
         {
            return r;
         }
         currencies(r);
         return {"petDungeonSetting":r.petDungeonSetting};
      }
      
      private static function valid(r:Object) : Boolean
      {
         var d:Object = r ? r.localPetTrial : null;
         return r && r.code == 200 && d && d.owner && d.record && String(d.token).length == 32 && d.config && d.choices && d.locked && r.petDungeonTeam is Array && r.petDungeonTeam.length == 3 && r.petDungeonSetting && isFinite(Number(r.petDungeonSetting.trialStone)) && isFinite(Number(r.petDungeonSetting.lingyu));
      }
      
      private static function accept(r:Object) : void
      {
         snapshot = r;
         snapshotOwner = owner();
         snapshotRid = rid();
         restoreFlags();
         manager().updatePetDungeonSetting(r);
         cls("com.ywxgame.models.manager.EveryDaySetting").getIns().initData(r);
         currencies(r);
      }
      
      private static function refreshViews() : void
      {
         var s:Object = null;
         for(var v:Object in views)
         {
            s = views[v];
            if(s && same(s.owner,s.rid))
            {
               v.updateData();
               v.updateMyTeam();
            }
         }
      }
      
      private static function request(route:String, q:Object, done:Function = null) : void
      {
         var id:String;
         var delivered:Boolean;
         var o:Object;
         var p:Object;
         var C:Class;
         var fail:Function;
         if(busy)
         {
            warn("正在保存试炼数据，请稍候");
            return;
         }
         busy = true;
         o = owner();
         id = rid();
         delivered = false;
         C = cls("models.proxys.RequestProxy") as Class;
         p = new C();
         fail = function(r:Object = null):void
         {
            if(delivered || !same(o,id))
            {
               return;
            }
            delivered = true;
            busy = false;
            restoreFlags();
            refreshViews();
            warn(r && (r.error || r.msg) ? String(r.error || r.msg) : "试炼数据未确认，请关闭面板后重新打开；已保存的结果会保留");
         };
         p.sendMessage(route,function(r:Object):void
         {
            if(delivered || !same(o,id))
            {
               return;
            }
            if(!valid(r))
            {
               fail(r);
               return;
            }
            delivered = true;
            busy = false;
            accept(r);
            if(r.consume && r.consume.length)
            {
               notify("CMD_CONSUME_ITEM",r);
            }
            refreshViews();
            if(done != null)
            {
               done(r);
            }
         },q,function(r:Object):void
         {
            if(!r || r.code != 200)
            {
               fail(r);
            }
         },fail);
         setTimeout(function():void
         {
            if(!delivered)
            {
               fail();
            }
         },15000);
      }
      
      public static function bind(v:Object) : void
      {
         if(!isLocal())
         {
            return;
         }
         views[v] = {
            "owner":owner(),
            "rid":rid()
         };
         if(!ready())
         {
            snapshot = null;
            snapshotOwner = null;
            launch = null;
            busy = false;
         }
         request("scene.petHandler.getLocalPetTrial",{},null);
      }
      
      public static function detach(v:Object) : void
      {
         delete views[v];
      }
      
      public static function choices(a:Array) : Array
      {
         var index:Object = null;
         var all:Array = null;
         if(!isLocal())
         {
            return a;
         }
         for each(var row:Object in a)
         {
            row.monsterIds = [];
            row.elfIds = [];
            if(!(!ready() || snapshot.localPetTrial.locked[String(row.id)]))
            {
               index = snapshot.localPetTrial.choices[String(row.id)];
               if(!(index === undefined || int(index) < 0))
               {
                  all = String(row.monsterId).split(";");
                  if(int(index) < all.length)
                  {
                     row.monsterIds = String(all[int(index)]).split(",");
                     if(row.elfid)
                     {
                        all = String(row.elfid).split(";");
                        if(int(index) < all.length)
                        {
                           row.elfIds = String(all[int(index)]).split(",");
                        }
                     }
                  }
               }
            }
         }
         return a;
      }
      
      public static function decorate(v:Object, txt:TextField, fight:Object, reset:Object) : void
      {
         if(!isLocal())
         {
            return;
         }
         var enabled:Boolean = ready() && !busy;
         var reason:String = "";
         if(ready() && !manager().canGoNextLayer)
         {
            reason = String(snapshot.localPetTrial.locked[String(manager().currLevelVo.id)] || "");
         }
         if(!ready())
         {
            reason = "正在读取试炼记录，请稍候";
         }
         fight.mouseEnabled = enabled && reason == "";
         fight.mouseChildren = enabled && reason == "";
         fight.alpha = enabled && reason == "" ? 1 : 0.55;
         reset.mouseEnabled = enabled;
         reset.mouseChildren = enabled;
         txt.wordWrap = false;
         txt.width = 152;
         txt.height = 25;
         if(reason != "")
         {
            txt.wordWrap = true;
            txt.width = 225;
            txt.height = 42;
            txt.text = reason;
         }
      }
      
      public static function action(kind:String, q:Object) : void
      {
         if(!ready())
         {
            warn("请关闭后重新打开宠物试练，先读取当前存档");
            return;
         }
         var route:String = "scene.petHandler." + kind;
         q = metadata(q);
         if(kind == "resetPetChallengeDungeon")
         {
            q.localResetCost = cls("com.ywxgame.models.manager.EveryDaySetting").getIns().petDungeonResetCnt > 0 ? 400 : 0;
         }
         request(route,q);
      }
      
      public static function start(q:Object, cb:Function, startBack:Function) : void
      {
         var reason:Object;
         if(!ready())
         {
            warn("请重新打开宠物试练后挑战");
            return;
         }
         reason = snapshot.localPetTrial.locked[String(q.petDungeonId)];
         if(reason)
         {
            warn(String(reason));
            return;
         }
         request("scene.petHandler.beginChallengeDungeon",metadata(q),function(r:Object):void
         {
            var session:Object = r.localPetTrialSession;
            if(!session || session.owner != r.localPetTrial.owner || String(session.token).length != 32 || session.status != "active" || int(session.petDungeonId) != int(q.petDungeonId))
            {
               warn("战斗记录无效，请重新进入试练");
               return;
            }
            launch = {
               "owner":owner(),
               "rid":rid(),
               "session":session
            };
            if(cb != null)
            {
               cb();
            }
            startBack(r);
         });
      }
      
      public static function create(p:Object) : Boolean
      {
         if(!isLocal() || !p || !p.isPetTower)
         {
            return false;
         }
         if(!launch || !same(launch.owner,launch.rid) || int(launch.session.mid) != int(p.Config.id))
         {
            warn("试炼战斗记录已变化，请从原版入口重新开始");
            notify("nfLoadingAssetscomplete");
            cls("models.managers.CommandModelManager").gtoToLastTown();
            return true;
         }
         cls("localfix.StageDetails").beginRequest();
         p.save.localPetTrial = {
            "owner":launch.owner,
            "rid":launch.rid,
            "session":launch.session,
            "pending":false,
            "done":false
         };
         launch = null;
         p.ServerRand = p.MyRand;
         cls("models.managers.BattleModelManager").getIns().buildDrops(null);
         // Formation previews must leave the object registry before the battle map is created.
         var previews:Object = cls("com.wdcgame.engine.display.GameObject").FindGameObjectsByName("ManDisplay");
         for each(var preview:Object in previews)
         {
            preview.Destroy();
         }
         notify("cmdCreateBattle",p);
         return true;
      }
      
      private static function sessionQuery(s:Object, q:Object) : Object
      {
         q.localOwner = s.session.owner;
         q.localSession = s.session.token;
         q.petDungeonId = s.session.petDungeonId;
         q.mid = s.session.mid;
         return q;
      }
      
      public static function decorateRequest(req:Object) : void
      {
         var p:Object = null;
         if(!isLocal() || !req)
         {
            return;
         }
         if(req.route == "scene.petHandler.endChallengeDugeon")
         {
            p = battle();
            var s:Object = p && p.save ? p.save.localPetTrial : null;
            if(s && same(s.owner,s.rid))
            {
               req.param = sessionQuery(s,req.param || {});
               watchFinish(req,p,s);
            }
         }
         else if((req.route == "scene.shopHandler.buy" || req.route == "scene.shopHandler.buyMall") && req.param && int(req.param.shopId) >= 24001 && int(req.param.shopId) <= 24024)
         {
            req.param = metadata(req.param);
         }
      }
      
      private static function watchFinish(req:Object, p:Object, s:Object) : void
      {
         var original:Function;
         var session:String;
         var payload:Object;
         var live:Function;
         var generation:int = int(s.finishGeneration) + 1;
         s.finishGeneration = generation;
         s.finishAttempts = int(s.finishAttempts) + 1;
         s.pending = true;
         session = String(s.session.token);
         original = req.alwaycallBackFunc;
         payload = JSON.parse(JSON.stringify(req.param));
         live = function():Boolean
         {
            return same(s.owner,s.rid) && battle() === p && p.save.localPetTrial === s && String(s.session.token) == session && int(s.finishGeneration) == generation && !s.done;
         };
         req.alwaycallBackFunc = function(r:Object):void
         {
            if(!live())
            {
               return;
            }
            s.finishGeneration = generation + 1;
            s.pending = false;
            if(original != null)
            {
               original(r);
            }
         };
         req.isErrorBack = false;
         setTimeout(function():void
         {
            var cb:Function = null;
            var C:Class = null;
            if(!live() || !s.pending)
            {
               return;
            }
            s.finishGeneration = generation + 1;
            s.pending = false;
            if(s.exitCallback != null)
            {
               cb = s.exitCallback;
               s.exitCallback = null;
               exit(p,null,cb);
               return;
            }
            if(int(s.finishAttempts) < 2)
            {
               warn("结算回复未收到，正在重试同一场试炼；不会重复领奖");
               C = cls("models.vo.RequestVO") as Class;
               var retry:Object = new C("scene.petHandler.endChallengeDugeon",payload,null,original);
               notify("cmdRequestServer",retry);
            }
            else
            {
               warn("试炼结算暂未确认，可退出后重进；已保存的奖励不会重复领取");
            }
         },15000);
      }
      
      public static function shopResponse(route:String, q:Object, r:Object) : void
      {
         var keep:Array = null;
         if(!isLocal() || !q || int(q.shopId) < 24001 || int(q.shopId) > 24024 || !ready() || !valid(r) || q.localOwner != snapshot.localPetTrial.owner)
         {
            return;
         }
         if(route == "scene.shopHandler.buy" || route == "scene.shopHandler.buyMall")
         {
            accept(r);
            refreshViews();
            if(r.consume is Array)
            {
               keep = [];
               for each(var x:Object in r.consume)
               {
                  if(x.subType != "trialStone" && x.subType != "lingyu")
                  {
                     keep.push(x);
                  }
               }
               r.consume = keep;
            }
         }
      }
      
      public static function finishResponse(result:Object, r:Object) : Boolean
      {
         var s:Object;
         var p:Object;
         var retryExit:Function;
         var exitCallback:Function;
         if(!isLocal())
         {
            return true;
         }
         p = battle();
         s = p && p.save ? p.save.localPetTrial : null;
         if(!s || !same(s.owner,s.rid))
         {
            return false;
         }
         s.pending = false;
         if(!valid(r) || r.localPetTrial.owner != s.session.owner)
         {
            warn(r && (r.error || r.msg) ? String(r.error || r.msg) : "试炼结果尚未保存，请重试或退出后重新挑战");
            if(s.exitCallback != null)
            {
               retryExit = s.exitCallback;
               s.exitCallback = null;
               exit(p,null,retryExit);
            }
            return false;
         }
         if(s.done)
         {
            return false;
         }
         if(Boolean(result.win) != Boolean(r.win))
         {
            warn("本场胜负记录不一致，请退出后重新挑战");
            return false;
         }
         s.done = true;
         accept(r);
         p.isSettle = true;
         if(s.exitCallback != null)
         {
            exitCallback = s.exitCallback;
            s.exitCallback = null;
            setTimeout(function():void
            {
               exitCallback({"code":200});
            },0);
         }
         return true;
      }
      
      public static function retry() : Boolean
      {
         var p:Object;
         if(!isLocal())
         {
            return false;
         }
         p = battle();
         if(!p || !p.isPetTower)
         {
            return false;
         }
         if(!p.isSettle || !ready())
         {
            warn("请先等待本场结果保存");
            return true;
         }
         if(manager().canGoNextLayer)
         {
            warn("本周天已经通过，请返回试炼面板进入下一周天或重置");
            return true;
         }
         manager().startFight({"petDungeonId":manager().currLevelVo.id},function():void
         {
            cls("com.wdcgame.frame.ApplicationFacade").getInstance().removeMediator("GameOverMediator");
            notify("CLOSE_MODULE",null);
         });
         return true;
      }
      
      public static function exit(p:Object, result:Object, done:Function) : Boolean
      {
         var s:Object;
         var proxy:Object;
         var delivered:Boolean;
         var C:Class;
         var fail:Function;
         if(!isLocal() || !p || !p.isPetTower)
         {
            return false;
         }
         s = p.save.localPetTrial;
         if(p.isSettle)
         {
            done({"code":200});
            return true;
         }
         if(!s || !same(s.owner,s.rid))
         {
            warn("试炼战斗记录不匹配，请重新进入存档");
            return true;
         }
         if(s.pending)
         {
            s.exitCallback = done;
            return true;
         }
         s.pending = true;
         C = cls("models.proxys.RequestProxy") as Class;
         proxy = new C();
         delivered = false;
         fail = function(r:Object = null):void
         {
            if(delivered || !same(s.owner,s.rid))
            {
               return;
            }
            delivered = true;
            s.pending = false;
            warn(r && (r.error || r.msg) ? String(r.error || r.msg) : "退出试炼未确认，请重试");
         };
         proxy.sendMessage("scene.petHandler.abandonLocalPetTrial",function(r:Object):void
         {
            if(delivered || !same(s.owner,s.rid))
            {
               return;
            }
            if(!valid(r) || r.localPetTrial.owner != s.session.owner)
            {
               fail(r);
               return;
            }
            delivered = true;
            s.pending = false;
            s.done = true;
            accept(r);
            p.isSettle = true;
            done(r);
         },sessionQuery(s,{}),function(r:Object):void
         {
            if(!r || r.code != 200)
            {
               fail(r);
            }
         },fail);
         setTimeout(function():void
         {
            if(!delivered)
            {
               fail();
            }
         },15000);
         return true;
      }
      
      public static function bindLayout(v:Object, left:Array, right:Array, update:Function) : void
      {
         if(!isLocal())
         {
            return;
         }
         layouts[v] = {
            "left":left,
            "right":right,
            "update":update
         };
         v.addEventListener("addedToStage",onLayout);
      }
      
      private static function onLayout(e:Event) : void
      {
         var i:int = 0;
         var v:Object = e.currentTarget;
         if(e.target !== v)
         {
            return;
         }
         var st:Object = layouts[v];
         if(!st)
         {
            return;
         }
         if(!ready())
         {
            warn("试炼数据尚未读取，请稍后重新布阵");
            v.removeFromParent();
            return;
         }
         restoreFlags();
         var team:Array = manager().petTeams;
         i = 0;
         while(i < 3)
         {
            st.right[i].setUpDown(team[i] || null,team[i] != null);
            i++;
         }
         for each(var item:Object in st.left)
         {
            if(item.petVo)
            {
               item.setData(item.petVo);
            }
         }
         v.isDo = false;
         st.update();
      }
      
      public static function detachLayout(v:Object) : void
      {
         v.removeEventListener("addedToStage",onLayout);
         delete layouts[v];
      }
      
      public static function skipEffect(vo:Object, icon:Boolean) : Boolean
      {
         if(!isLocal() || icon || !vo)
         {
            return false;
         }
         var p:Object = battle();
         if(!p || !p.isPetTower)
         {
            return false;
         }
         var resource:Object = cls("com.wdcgame.engine.managers.ResourceManager").getIns().getResourceByID(vo.config.resourceId);
         return resource && /(^|[\\\/])(5050|5079|5162|5174|5209|5211)\.swf(?:\?.*)?$/.test(String(resource.getBuffBattleUrl()));
      }
   }
}

