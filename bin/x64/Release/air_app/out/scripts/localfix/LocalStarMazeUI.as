package localfix
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   import flash.utils.setTimeout;
   
   public final class LocalStarMazeUI
   {
      
      private static var snapshot:Object;
      
      private static var snapshotOwner:Object;
      
      private static var snapshotRid:String;
      
      private static var operation:Object;
      
      private static var view:Object;
      
      private static var status:TextField;
      
      private static var mapRequest:Object;
      
      private static const ROOT:String = "scene.localStarMazeHandler.";
      
      private static const PIN:String = "7ef127039aa0abdfb4512ed6d6a1494fb8d16101483268cd10461f5b7db27a98";
      
      private static var generation:int = 0;
      
      private static var serial:int = 0;
      
      private static const ROUTES:Object = {
         "getMapData":"info",
         "goto":"goto",
         "enterDungeon":"enter",
         "finishDungeon":"finish",
         "selectOption":"event",
         "getRewardList":"rewards",
         "chooseReward":"choose",
         "getShopData":"shop",
         "buy":"buy",
         "reset":"reset",
         "nextChapter":"next",
         "getFinishRewardFree":"free",
         "getFinishRewardWithTicket":"paid",
         "resurrect":"revive"
      };
      
      public function LocalStarMazeUI()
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
      
      public static function chapter(n:int) : int
      {
         return n >= 1 && n <= 3 ? n : 1;
      }
      
      private static function um() : Object
      {
         return cls("models.managers.UserModelManager").getIns();
      }
      
      private static function owner() : Object
      {
         var _loc3_:*;
         try
         {
            return um().playerUserVo1;
         }
         catch(e:Error)
         {
            _loc3_ = null;
         }
         return _loc3_;
      }
      
      private static function rid() : String
      {
         var _loc4_:String;
         var id:Object = null;
         try
         {
            id = cls("modules.utils.Unify").rid;
            return id == null ? "" : String(id);
         }
         catch(e:Error)
         {
            _loc4_ = "";
         }
         return _loc4_;
      }
      
      private static function battle() : Object
      {
         var _loc3_:*;
         try
         {
            return cls("com.wdcgame.engine.core.GameFrame").battleModelManager.levelInfo;
         }
         catch(e:Error)
         {
            _loc3_ = null;
         }
         return _loc3_;
      }
      
      private static function isMaze(p:Object) : Boolean
      {
         return isLocal() && Boolean(p) && Boolean(p.Config) && Boolean(p.isXingDou);
      }
      
      private static function same(o:Object, id:String) : Boolean
      {
         return o != null && id != "" && owner() === o && rid() == id;
      }
      
      private static function ready() : Boolean
      {
         return Boolean(snapshot) && same(snapshotOwner,snapshotRid);
      }
      
      private static function live(p:Object) : Object
      {
         var s:Object = p && p.save ? p.save.localStarMaze : null;
         return isMaze(p) && s && same(s.owner,s.rid) && int(p.Config.id) == int(s.level) ? s : null;
      }
      
      private static function notify(n:String, v:Object = null, t:String = null) : void
      {
         cls("com.wdcgame.frame.ApplicationFacade").getInstance().sendNotification(n,v,t);
      }
      
      private static function warn(t:String) : void
      {
         cls("modules.utils.CreateComponent").createAutoWarnBar(t);
      }
      
      private static function clone(v:Object) : Object
      {
         return JSON.parse(JSON.stringify(v));
      }
      
      private static function uid() : String
      {
         var i:int = 0;
         var s:String = "";
         i = 0;
         while(i < 32)
         {
            s += (int(Math.random() * 16)).toString(16);
            i++;
         }
         return s;
      }
      
      private static function message(r:Object) : String
      {
         return r && (r.error || r.msg) ? String(r.error || r.msg) : "星斗回复未确认，请重开面板重试；已保存的路线和奖励资格会保留";
      }
      
      private static function probe(tag:String) : void
      {
         try
         {
            new URLLoader().load(new URLRequest("http://127.0.0.1:8000/__zm5sp/S_" + tag));
         }
         catch(e:Error)
         {
         }
      }
      
      private static function valid(r:Object) : Boolean
      {
         var ok:Boolean = owner() != null && rid() != "" && Boolean(r) && r.code == 200 && Boolean(r.data) && r.data.map is Array && r.data.event is Array && Boolean(r.localStarMaze) && r.localStarMaze.config == "7ef127039aa0abdfb4512ed6d6a1494fb8d16101483268cd10461f5b7db27a98" && String(r.localStarMaze.record) == rid() && String(r.localStarMaze.token).length == 32 && r.localStarMaze.items is Array;
         probe("VALID_" + (ok ? "1" : "0") + "_own" + (owner() != null ? 1 : 0) + "_rid" + (rid() != "" ? 1 : 0) + "_code" + (r ? r.code : "nil"));
         return ok;
      }
      
      private static function accept(r:Object) : void
      {
         var type:String;
         var bm:Object = null;
         probe("ACC_ENTER");
         if(!valid(r) || ready() && int(r.localStarMaze.revision) < int(snapshot.localStarMaze.revision))
         {
            probe("ACC_EARLYRETURN_ready" + (ready() ? 1 : 0));
            return;
         }
         snapshot = r;
         snapshotOwner = owner();
         snapshotRid = rid();
         probe("ACC_PRE_EW");
         try
         {
            cls("com.ywxgame.models.manager.EveryWeekSetting").getIns().initData(r);
            probe("ACC_POST_EW");
         }
         catch(e1:Error)
         {
            probe("ACC_EW_THROW_" + e1.errorID);
         }
         try
         {
            if(r.hasOwnProperty("ticket"))
            {
               um().getCurretPlayerInfo().ticket = Number(r.ticket);
            }
            probe("ACC_POST_TICKET");
         }
         catch(e2:Error)
         {
            probe("ACC_TICKET_THROW_" + e2.errorID);
         }
         try
         {
            if(r.bag)
            {
               bm = cls("com.ywxgame.models.manager.BagModelManager").getIns();
               type = bm.type;
               bm.initData(r.bag);
               bm.type = type || "equipment";
            }
         }
         catch(e3:Error)
         {
            probe("ACC_BAG_THROW_" + e3.errorID);
         }
         probe("ACC_PRE_STATUS_status" + (status ? 1 : 0));
         if(status)
         {
            status.text = "";
            status.visible = false;
         }
         probe("ACC_DONE");
      }
      
      public static function begin() : void
      {
         if(!isLocal())
         {
            return;
         }
         generation += 1;
         if(!ready())
         {
            snapshot = null;
            snapshotOwner = null;
            snapshotRid = "";
         }
         if(operation && !operation.check())
         {
            operation = null;
         }
         cls("xingdou.MazeDungeonGoToNodeCmd").HasSend = false;
      }
      
      public static function bind(v:DisplayObjectContainer) : void
      {
         if(!isLocal())
         {
            return;
         }
         view = v;
         if(status && status.parent)
         {
            status.parent.removeChild(status);
         }
         status = new TextField();
         status.x = 110;
         status.y = 525;
         status.width = 500;
         status.height = 24;
         status.selectable = false;
         status.defaultTextFormat = new TextFormat("Microsoft YaHei",14,16773035,true,null,null,null,null,"center");
         status.addEventListener("click",retry);
         v.addChild(status);
         status.visible = operation != null;
         status.text = operation ? "正在读取本档星斗幻境…" : "";
         probe("BIND_op" + (operation ? 1 : 0) + "_ready" + (ready() ? 1 : 0) + "_txt" + status.text.length);
      }
      
      public static function unbind(v:Object) : void
      {
         if(view !== v)
         {
            return;
         }
         if(status)
         {
            status.removeEventListener("click",retry);
            if(status.parent)
            {
               status.parent.removeChild(status);
            }
         }
         status = null;
         view = null;
         generation += 1;
      }
      
      private static function retry(e:MouseEvent = null) : void
      {
         if(mapRequest && !operation)
         {
            request(mapRequest);
         }
      }
      
      private static function release(op:Object) : void
      {
         if(operation === op)
         {
            operation = null;
         }
      }
      
      private static function own(kind:String) : Object
      {
         var s:Object;
         var battleOp:Boolean;
         var p:Object;
         var op:Object;
         if(operation && !operation.check())
         {
            operation = null;
         }
         if(operation)
         {
            return null;
         }
         p = battle();
         s = live(p);
         battleOp = kind == "finish" || kind == "revive" || kind == "leave";
         op = {
            "id":++serial,
            "owner":owner(),
            "rid":rid(),
            "generation":generation,
            "p":p,
            "battleOp":battleOp
         };
         op.check = function():Boolean
         {
            return operation === op && same(op.owner,op.rid) && (op.battleOp ? battle() === op.p && live(op.p) != null : op.generation == generation);
         };
         operation = op;
         return op;
      }
      
      private static function send(kind:String, q:Object, ok:Function, fail:Function, op:Object) : void
      {
         var done:Boolean = false;
         var round:int = 0;
         var tries:int = 0;
         var eligible:Function = function():Boolean
         {
            if(done)
            {
               return false;
            }
            if(!op.check())
            {
               done = true;
               round += 1;
               release(op);
               return false;
            }
            return true;
         };
         var failure:Function = function(r:Object = null):void
         {
            if(!eligible())
            {
               if(kind == "info" && status)
               {
                  status.visible = true;
                  status.text = "读取未确认，点击此处重试";
               }
               return;
            }
            done = true;
            round += 1;
            fail(r);
         };
         var attempt:Function = function():void
         {
            var C:Class;
            var proxy:Object;
            var data:Object;
            var mine:int;
            if(!eligible())
            {
               return;
            }
            tries += 1;
            mine = ++round;
            C = cls("models.proxys.RequestProxy") as Class;
            proxy = new C();
            data = clone(q);
            data._localStarMazePass = true;
            proxy.sendMessage("scene.localStarMazeHandler." + kind,function(r:Object):void
            {
               probe("CB_" + kind + "_r" + (r ? "code" + r.code : "nil"));
               if(kind == "info" && valid(r))
               {
                  probe("DIRECT_ACCEPT");
                  done = true;
                  round += 1;
                  accept(r);
                  probe("DIRECT_POST_ACC_OKCALL");
                  ok(r);
                  probe("DIRECT_POST_OK");
                  return;
               }
               if(!eligible() || mine != round)
               {
                  probe("CB_SWALLOW_elig" + (Boolean(eligible()) ? 1 : 0) + "_mine" + mine + "_round" + round);
                  return;
               }
               if(!valid(r))
               {
                  failure(r);
                  return;
               }
               done = true;
               round += 1;
               accept(r);
               ok(r);
            },data,function(r:Object):void
            {
               if(eligible() && mine == round && (!r || r.code != 200))
               {
                  failure(r);
               }
            },function(r:Object = null):void
            {
               if(eligible() && mine == round)
               {
                  failure(r);
               }
            });
            setTimeout(function():void
            {
               if(!eligible() || mine != round)
               {
                  return;
               }
               if(tries < 2)
               {
                  attempt();
               }
               else
               {
                  failure();
               }
            },10000);
         };
         attempt();
      }
      
      private static function queryArgs() : Object
      {
         var q:Object = {"localRecord":rid()};
         var s:Object = live(battle());
         if(s)
         {
            q.localLiveBattle = s.battleId;
         }
         return q;
      }
      
      private static function stamp(q:Object) : Object
      {
         var m:Object = snapshot.localStarMaze;
         q.localRecord = rid();
         q.localOwner = m.owner;
         q.localConfig = "7ef127039aa0abdfb4512ed6d6a1494fb8d16101483268cd10461f5b7db27a98";
         q.localToken = m.token;
         q.localWeek = m.week;
         q.localRun = m.runId;
         q.localRequest = uid();
         return q;
      }
      
      private static function callbacks(req:Object, r:Object) : void
      {
         var g:Object = null;
         if(!req)
         {
            return;
         }
         var safe:Object = clone(r);
         safe.give = [];
         safe.consume = [];
         var gifts:Object = r.localMazeGifts || r.give;
         var consumes:Object = r.localMazeConsume || r.consume;
         for each(g in gifts)
         {
            if(g && g.type == "mazeProp")
            {
               safe.give.push(clone(g));
            }
         }
         for each(g in consumes)
         {
            if(g && g.type == "mazeProp")
            {
               safe.consume.push(clone(g));
            }
         }
         var a:Function = req.alwaycallBackFunc;
         var n:Function = req.callBackFunc;
         if(a != null)
         {
            a(safe);
         }
         if(n != null)
         {
            n(safe);
         }
      }
      
      private static function show(r:Object) : void
      {
         if(!r.replayed && r.localGifts && r.localGifts.length)
         {
            notify("CMD_SHOW_ITEM",{"give":r.localGifts});
         }
         notify("UPDATE_ITEM");
         notify("UPDATE_MAIN");
      }
      
      private static function definitive(r:Object) : Boolean
      {
         return Boolean(r) && r.hasOwnProperty("code") && int(r.code) >= 400 && int(r.code) <= 599;
      }
      
      private static function drainExit(p:Object, s:Object) : void
      {
         var cb:Function;
         if(!s || !s.exitBack)
         {
            return;
         }
         cb = s.exitBack;
         delete s.exitBack;
         setTimeout(function():void
         {
            if(live(p))
            {
               exit(p,null,cb);
            }
         },0);
      }
      
      private static function localExit(p:Object, s:Object, callback:Function) : void
      {
         s.settled = true;
         delete s.retry;
         delete s.pendingFinish;
         p.isSettle = true;
         callback({
            "code":200,
            "give":[],
            "consume":[]
         });
      }
      
      public static function request(req:Object) : Boolean
      {
         var q:Object;
         var kind:String;
         var route:String;
         var op:Object;
         var session:Object;
         var p:Object;
         var params:Object;
         var failure:Function;
         var complete:Function;
         if(!isLocal() || !req || req.param && req.param._localStarMazePass)
         {
            return false;
         }
         route = String(req.route);
         q = req.param || {};
         if(route.indexOf("scene.mazeHandler.") == 0)
         {
            kind = ROUTES[route.substr("scene.mazeHandler.".length)];
         }
         else
         {
            if(!(route == "scene.shopHandler.buy" && (int(q.shopId || q.id)) == 99001))
            {
               return false;
            }
            kind = "strength";
         }
         if(!kind)
         {
            warn("该星斗分支暂不可用");
            return true;
         }
         if(!owner() || !rid())
         {
            warn("请先进入角色存档");
            return true;
         }
         if(kind == "info")
         {
            mapRequest = req;
         }
         op = own(kind);
         if(!op)
         {
            warn("请等待本次星斗操作确认");
            return true;
         }
         p = battle();
         session = live(p);
         if((kind == "finish" || kind == "revive") && !session)
         {
            release(op);
            warn("本场星斗记录缺失，请返回原版入口");
            return true;
         }
         params = clone(q);
         delete params._localStarMazePass;
         if(session && (kind == "finish" || kind == "revive"))
         {
            params.localBattle = session.battleId;
            params.localLevel = session.level;
         }
         failure = function(r:Object = null):void
         {
            release(op);
            cls("xingdou.MazeDungeonGoToNodeCmd").HasSend = false;
            if(kind == "finish" && session)
            {
               if(definitive(r))
               {
                  delete session.retry;
                  delete session.pendingFinish;
                  drainExit(p,session);
               }
               else
               {
                  session.retry = req;
               }
            }
            if((kind == "choose" || kind == "revive") && req.alwaycallBackFunc != null)
            {
               req.alwaycallBackFunc({
                  "code":400,
                  "error":message(r),
                  "give":[],
                  "consume":[]
               });
            }
            if(status)
            {
               status.visible = true;
               status.text = "读取未确认，点击此处重试";
            }
            warn(message(r));
         };
         complete = function(r:Object):void
         {
            release(op);
            if(session && kind == "finish")
            {
               session.settled = true;
               delete session.retry;
               delete session.pendingFinish;
            }
            callbacks(req,r);
            show(r);
            drainExit(p,session);
         };
         if(kind == "info")
         {
            send("info",queryArgs(),complete,failure,op);
            return true;
         }
         if(kind == "finish" && session.pendingFinish)
         {
            send(kind,clone(session.pendingFinish),complete,failure,op);
            return true;
         }
         send("info",queryArgs(),function(r:Object):void
         {
            var payload:Object = stamp(params);
            if(session && (String(payload.localRun) != String(session.runId) || !r.localStarMaze.battle || String(r.localStarMaze.battle.id) != String(session.battleId)))
            {
               failure({
                  "code":400,
                  "error":"探索路线已变化，未提交旧战斗结果"
               });
               return;
            }
            if(kind == "finish")
            {
               session.pendingFinish = clone(payload);
            }
            send(kind,payload,complete,failure,op);
         },failure,op);
         return true;
      }
      
      public static function localReply(r:Object) : Boolean
      {
         return isLocal() && Boolean(r) && r.localStarMaze != null && valid(r);
      }
      
      public static function sync(r:Object, bag:Object, update:Function, manager:Object) : void
      {
         var i:int = 0;
         var j:int = 0;
         var v:Object = null;
         var row:Object = null;
         var m:Object = null;
         var cfg:Object = null;
         if(!localReply(r))
         {
            return;
         }
         m = r.localStarMaze;
         var desired:Array = m.items;
         var existing:Array = [];
         var C:Class = cls("xingdou.MazePropVO") as Class;
         i = 0;
         while(i < bag.length)
         {
            existing.push(bag[i]);
            i++;
         }
         bag.length = 0;
         for each(row in desired)
         {
            cfg = manager.GetPropConfigById(int(row.id));
            if(!cfg)
            {
               throw new Error("星斗秘宝配置缺失：" + row.id);
            }
            v = null;
            j = 0;
            while(j < existing.length)
            {
               if(existing[j] && int(existing[j].config.id) == int(row.id) && int(existing[j].amount) == int(row.count) && int(existing[j].totalCount) == int(row.time))
               {
                  v = existing[j];
                  existing[j] = null;
                  break;
               }
               j++;
            }
            if(!v)
            {
               v = new C();
               v.type = "mazeProp";
               v.config = cfg;
               v.useCount = 0;
               v.amount = int(row.count);
               v.totalCount = int(row.time);
            }
            bag.push(v);
         }
         update();
         manager.posHistory = clone(r.data.posHistory);
         if(m.pos)
         {
            notify("NF_MazeDungeon_GO_TO",manager.pos);
         }
         notify("NF_UPDATE_COIN_STRENGTH");
      }
      
      public static function configure(p:Object) : void
      {
         var m:Object = null;
         if(!isMaze(p))
         {
            return;
         }
         m = ready() ? snapshot.localStarMaze : null;
         var b:Object = m ? m.battle : null;
         if(!b || b.status != "active" || int(b.level) != int(p.Config.id))
         {
            throw new Error("星斗战斗尚未确认，不能进入关卡");
         }
         p.save.localStarMaze = {
            "owner":owner(),
            "rid":rid(),
            "runId":String(m.runId),
            "battleId":String(b.id),
            "level":int(b.level),
            "settled":false
         };
      }
      
      public static function reviveGate() : Boolean
      {
         var p:Object = battle();
         if(!isMaze(p) || !cls("com.wdcgame.engine.core.GameFrame").battleModelManager.getMeAllRoleDead())
         {
            return false;
         }
         var manager:Object = cls("xingdou.MazeDungeonManager").getIns();
         for each(var u:Object in manager.users)
         {
            if(u && !u.isNotJoinBattle && manager.HasReviveItem(int(u.charId)))
            {
               return false;
            }
         }
         cls("controllers.battle.ReviveMzePlayerCmd").Sended = false;
         warn("本批仅接入星斗秘宝复活，背包还魂丹复活暂不可用");
         cls("models.managers.CommandModelManager").failXingDou();
         return true;
      }
      
      public static function eventOptions(id:int, txts:Array, mcs:Array) : void
      {
         var i:int = 0;
         var bad:Boolean = false;
         if(!isLocal() || !ready())
         {
            return;
         }
         var row:Object = cls("models.vo.module.ItemVoManager").getIns().getMazeEventById(id);
         var disabled:Object = snapshot.localStarMaze.unavailableRewards;
         i = 0;
         while(i < txts.length)
         {
            bad = row && disabled && disabled[String(row["reward_" + (i + 1)])] != null;
            mcs[i].mouseEnabled = !bad;
            mcs[i].mouseChildren = !bad;
            mcs[i].alpha = bad ? 0.5 : 1;
            if(bad)
            {
               txts[i].text = i + 1 + ". 特效资源缺失，暂不可用";
            }
            i++;
         }
      }
      
      public static function skin(target:DisplayObjectContainer, node:Object, mc:MovieClip, over:Function, out:Function) : MovieClip
      {
         if(!isLocal() || !ready() || !node)
         {
            return mc;
         }
         var x:int = int(node.rowNum);
         var y:int = int(node.index);
         var events:Array = snapshot.data.event;
         if(x < 0 || x >= events.length || y < 0 || y >= events[x].length)
         {
            return mc;
         }
         var value:Array = events[x][y];
         if(!value || int(value[0]) == 0 || mc && int(node.event[0]) == int(value[0]) && int(node.event[1]) == int(value[1]))
         {
            return mc;
         }
         var C:Class = cls("com.wdcgame.net.AssetManager").getIns().getClass("starMaze","icon_" + int(value[0])) as Class;
         if(!C)
         {
            return mc;
         }
         if(mc)
         {
            mc.removeEventListener("mouseOver",over);
            mc.removeEventListener("mouseOut",out);
            if(mc.parent === target)
            {
               target.removeChild(mc);
            }
         }
         node.event = clone(value);
         mc = new C() as MovieClip;
         mc.mouseChildren = false;
         mc.gotoAndStop(1);
         mc.addEventListener("mouseOver",over);
         mc.addEventListener("mouseOut",out);
         target.addChildAt(mc,0);
         return mc;
      }
      
      public static function exit(p:Object, result:Object, callback:Function) : Boolean
      {
         var s:Object;
         var old:Object;
         var op:Object;
         var fail:Function;
         if(!isMaze(p))
         {
            return false;
         }
         s = live(p);
         if(!s)
         {
            warn("本场星斗记录缺失，请重新进入存档");
            return true;
         }
         if(operation)
         {
            s.exitBack = callback;
            return true;
         }
         if(s.retry)
         {
            s.exitBack = callback;
            old = s.retry;
            delete s.retry;
            request(old);
            return true;
         }
         op = own("leave");
         if(!op)
         {
            return true;
         }
         fail = function(r:Object = null):void
         {
            release(op);
            warn(message(r));
         };
         send("info",queryArgs(),function(r:Object):void
         {
            var q:Object;
            var b:Object = r.localStarMaze.battle;
            if(String(r.localStarMaze.runId) != String(s.runId) || !b || String(b.id) != String(s.battleId))
            {
               release(op);
               warn("旧探索记录已变化，已退出本场；未修改新路线");
               localExit(p,s,callback);
               return;
            }
            q = stamp({
               "localBattle":s.battleId,
               "localLevel":s.level
            });
            send("leave",q,function(r:Object):void
            {
               release(op);
               s.settled = true;
               p.isSettle = true;
               callback(r);
            },fail,op);
         },fail,op);
         return true;
      }
   }
}

