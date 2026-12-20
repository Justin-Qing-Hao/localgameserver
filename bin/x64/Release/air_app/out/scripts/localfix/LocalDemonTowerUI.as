package localfix
{
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import flash.utils.setTimeout;
   
   public final class LocalDemonTowerUI
   {
      
      private static const PIN:String = "22b6a3ef768d35224a1eddb7a19d335b3bfb23c48fd040a3588ce844b7911674";
      
      private static const ROOT:String = "scene.demonTowerHandler.";
      
      private static var snapshot:Object;
      
      private static var snapshotOwner:Object;
      
      private static var snapshotRid:String;
      
      private static var launch:Object;
      
      private static var uiBusy:Boolean;
      
      private static var infoGeneration:int = 0;
      
      private static var consumed:Object = {};
      
      private static var claimed:Object = {};
      
      private static var boxes:Dictionary = new Dictionary(true);
      
      public function LocalDemonTowerUI()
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
      
      private static function same(o:Object, r:String) : Boolean
      {
         return owner() === o && rid() == r;
      }
      
      private static function ready() : Boolean
      {
         return snapshot && same(snapshotOwner,snapshotRid);
      }
      
      private static function manager() : Object
      {
         return cls("com.ywxgame.models.manager.DTManager").getIns();
      }
      
      private static function tower() : Object
      {
         return cls("models.managers.TowerModelManager").getIns();
      }
      
      private static function battle() : Object
      {
         return cls("com.wdcgame.engine.core.GameFrame").battleModelManager.levelInfo;
      }
      
      private static function model() : Object
      {
         return cls("models.managers.BattleModelManager").getIns();
      }
      
      private static function warn(s:String) : void
      {
         cls("modules.utils.CreateComponent").createAutoWarnBar(s);
      }
      
      private static function notify(n:String, v:Object = null, t:String = null) : void
      {
         cls("com.wdcgame.frame.ApplicationFacade").getInstance().sendNotification(n,v,t);
      }
      
      private static function uid() : String
      {
         var i:int = 0;
         var r:String = "";
         i = 0;
         while(i < 32)
         {
            r += (int(Math.random() * 16)).toString(16);
            i++;
         }
         return r;
      }
      
      private static function clone(v:Object) : Object
      {
         return JSON.parse(JSON.stringify(v));
      }
      
      private static function isTower(p:Object) : Boolean
      {
         return isLocal() && p && p.Config && int(p.Config.type) == 15 && int(p.Config.countdownMode) > 0;
      }
      
      private static function state(p:Object) : Object
      {
         return p && p.save ? p.save.localDemonTower : null;
      }
      
      private static function live(p:Object, s:Object) : Boolean
      {
         return s && battle() === p && state(p) === s && same(s.owner,s.rid);
      }
      
      private static function valid(r:Object) : Boolean
      {
         var m:Object = r ? r.localDemonTower : null;
         var d:Object = r ? r.demonTower : null;
         return r && r.code == 200 && m && m.owner && String(m.record) == rid() && m.config == "22b6a3ef768d35224a1eddb7a19d335b3bfb23c48fd040a3588ce844b7911674" && String(m.token).length == 32 && d && d.cur && d.cur.towerIds is Array && d.cur.towerIds.length == 5 && int(d.cur.layer) >= 1 && int(d.cur.layer) <= 16 && int(d.count) >= 0 && int(d.count) <= 5;
      }
      
      private static function accept(r:Object) : void
      {
         snapshot = r;
         snapshotOwner = owner();
         snapshotRid = rid();
         manager().initData(r);
         manager().maxId = int(r.localDemonTower.unlockedGroup);
      }
      
      public static function normalize(r:Object) : Object
      {
         if(!isLocal() || !r)
         {
            return r;
         }
         if(r.cur && !r.demonTower)
         {
            return {"demonTower":r};
         }
         return r;
      }
      
      private static function spending(r:Object) : void
      {
         var key:String = String(r.localDemonTower.owner) + "/" + (String(r.localCostReceipt || ""));
         if(r.localCostReceipt && !consumed[key])
         {
            consumed[key] = true;
            if(r.consume is Array && r.consume.length)
            {
               notify("CMD_CONSUME_ITEM",r);
            }
         }
         r.consume = [];
      }
      
      private static function meta(q:Object) : Object
      {
         var m:Object = null;
         if(!q)
         {
            q = {};
         }
         if(ready())
         {
            m = snapshot.localDemonTower;
            q.localOwner = m.owner;
            q.localToken = m.token;
            q.localConfig = m.config;
            q.localDay = m.day;
         }
         return q;
      }
      
      private static function query(p:Object, s:Object, q:Object) : Object
      {
         q.localOwner = s.session.owner;
         q.localConfig = "22b6a3ef768d35224a1eddb7a19d335b3bfb23c48fd040a3588ce844b7911674";
         q.localRun = s.session.run;
         q.localAttempt = s.session.id;
         q.localRoom = s.session.room;
         q.localTower = s.session.tower;
         q.mid = s.session.mid;
         return q;
      }
      
      private static function request(route:String, q:Object, ok:Function, fail:Function = null, guard:Function = null) : void
      {
         var o:Object = owner();
         var id:String = rid();
         var finished:Boolean = false;
         var generation:int = 0;
         var tries:int = 0;
         var eligible:Function = function():Boolean
         {
            return !finished && same(o,id) && (guard == null || guard());
         };
         var failure:Function = function(r:Object = null):void
         {
            if(!eligible())
            {
               return;
            }
            finished = true;
            generation = generation + 1;
            if(fail != null)
            {
               fail(r);
            }
            else
            {
               warn(r && (r.error || r.msg) ? String(r.error || r.msg) : "镇妖塔回复未确认，请重试；已保存结果会保留");
            }
         };
         var attempt:Function = function():void
         {
            var mine:int;
            var proxy:Object;
            var C:Class;
            if(!eligible())
            {
               return;
            }
            mine = ++generation;
            tries = tries + 1;
            C = cls("models.proxys.RequestProxy") as Class;
            proxy = new C();
            proxy.sendMessage(route,function(r:Object):void
            {
               if(!eligible() || mine != generation)
               {
                  return;
               }
               if(!valid(r) || q.localRun && (!r.localDemonTower.run || r.localDemonTower.run.id != q.localRun))
               {
                  failure(r);
                  return;
               }
               finished = true;
               generation = generation + 1;
               accept(r);
               spending(r);
               if(ok != null)
               {
                  ok(r);
               }
            },clone(q),function(r:Object):void
            {
               if(eligible() && mine == generation && (!r || r.code != 200))
               {
                  failure(r);
               }
            },function(r:Object = null):void
            {
               if(eligible() && mine == generation)
               {
                  failure(r);
               }
            });
            setTimeout(function():void
            {
               if(!eligible() || mine != generation)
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
            },12000);
         };
         attempt();
      }
      
      public static function info(layer:int) : void
      {
         var p:Object;
         var s:Object;
         var q:Object;
         var serial:int;
         if(!ready())
         {
            snapshot = null;
            snapshotOwner = null;
            launch = null;
            uiBusy = false;
            consumed = {};
            claimed = {};
            boxes = new Dictionary(true);
         }
         serial = ++infoGeneration;
         p = battle();
         s = state(p);
         q = {
            "layer":layer,
            "localRecord":rid()
         };
         if(live(p,s))
         {
            q.localLiveRun = s.session.run;
         }
         request("scene.demonTowerHandler.switchToLayer",q,function(r:Object):void
         {
            var id:String;
            var o:Object;
            notify("UPDATE_DATA");
            o = owner();
            id = rid();
            cls("com.ywxgame.models.manager.FightPowerManager").getIns().getFightPower(function(v:Object = null):void
            {
               if(serial == infoGeneration && same(o,id))
               {
                  notify("UPDATE_DATA");
               }
            });
         },null,function():Boolean
         {
            return serial == infoGeneration;
         });
      }
      
      public static function start(q:Object) : void
      {
         var requestData:Object;
         if(!ready() || uiBusy)
         {
            warn("请先等待镇妖塔记录读取完成");
            return;
         }
         uiBusy = true;
         requestData = meta({
            "type":int(q.type),
            "addCnt":int(manager().addCnt),
            "localGroup":int(snapshot.demonTower.cur.layer),
            "localRole":(cls("com.ywxgame.models.manager.SeverStoreManager").getIns().getIsJoin() == 1 ? 2 : 1),
            "localRequest":uid()
         });
         request("scene.demonTowerHandler.startLocalRun",requestData,function(r:Object):void
         {
            uiBusy = false;
            var run:Object = r.localDemonTower.run;
            if(!run || run.status != "prepared" || !(run.ids is Array) || run.ids.length != 5)
            {
               warn("本组挑战记录无效，请重新打开镇妖塔");
               return;
            }
            launch = {
               "owner":owner(),
               "rid":rid(),
               "run":run
            };
            manager().addCnt = int(run.extra);
            tower().type = int(run.type);
            notify("CLOSE_MODULE");
            setTimeout(function():void
            {
               if(!launch || launch.run !== run || !same(launch.owner,launch.rid))
               {
                  return;
               }
               try
               {
                  tower()["init"](int(run.group),run.ids.concat(),null);
               }
               catch(e:Error)
               {
                  cancelLoading(run,"镇妖塔初始化失败 " + e.message);
               }
            },1);
            setTimeout(function():void
            {
               if(launch && launch.run === run && !launch.created && same(launch.owner,launch.rid))
               {
                  cancelLoading(run,"镇妖塔加载超时，请重新进入");
               }
            },45000);
         },function(r:Object = null):void
         {
            uiBusy = false;
            warn(r && (r.error || r.msg) ? String(r.error || r.msg) : "开始挑战未确认，请重开面板恢复");
         });
      }
      
      private static function cancelLoading(run:Object, message:String) : void
      {
         if(launch && launch.run === run)
         {
            launch = null;
            notify("nfLoadingAssetscomplete");
            cls("models.managers.CommandModelManager").gtoToLastTown();
            warn(message);
         }
      }

      public static function clearSelection() : void
      {
         if(isLocal())
         {
            model().buildMonsters(null);
         }
      }
      
      public static function create(p:Object) : Boolean
      {
         var run:Object;
         var q:Object;
         var room:int;
         if(!isTower(p))
         {
            return false;
         }
         if(!launch || !same(launch.owner,launch.rid) || !ready())
         {
            warn("镇妖塔战斗记录已变化，请从原版面板重新开始");
            notify("nfLoadingAssetscomplete");
            cls("models.managers.CommandModelManager").gtoToLastTown();
            return true;
         }
         room = int(tower().currInd);
         run = launch.run;
         q = {
            "localOwner":run.owner,
            "localConfig":"22b6a3ef768d35224a1eddb7a19d335b3bfb23c48fd040a3588ce844b7911674",
            "localRun":run.id,
            "localRoom":room,
            "localTower":int(tower().currDungeonTowerConfig.id),
            "mid":int(p.Config.id),
            "type":int(run.type),
            "localBirths":clone(p.randomMonsterBirth || {}),
            "localBegin":uid()
         };
         cls("localfix.StageDetails").beginRequest();
         request("scene.demonTowerHandler.beginChallenge",q,function(r:Object):void
         {
            var a:Object = r.localTowerAttempt;
            if(!a || a.owner != run.owner || a.run != run.id || a.status != "active" || int(a.mid) != int(p.Config.id) || int(a.room) != room || String(a.id).length != 32)
            {
               launch = null;
               warn("开战回执无效，请重新进入镇妖塔");
               notify("nfLoadingAssetscomplete");
               cls("models.managers.CommandModelManager").gtoToLastTown();
               return;
            }
            p.save.localDemonTower = {
               "owner":launch.owner,
               "rid":launch.rid,
               "session":a,
               "won":false,
               "settled":false,
               "pending":false,
               "baseApplied":false,
               "waiters":[],
               "nextBox":0
            };
            p.ServerRand = p.MyRand;
            model().buildDrops(null);
            notify("cmdCreateBattle",p);
            if(launch && launch.run === run)
            {
               launch.created = true;
            }
         },function(r:Object = null):void
         {
            notify("nfLoadingAssetscomplete");
            cls("models.managers.CommandModelManager").gtoToLastTown();
            launch = null;
            warn(r && (r.error || r.msg) ? String(r.error || r.msg) : "镇妖塔开战未确认，请重新打开面板");
         },function():Boolean
         {
            return launch && launch.run === run && same(launch.owner,launch.rid) && int(tower().currInd) == room;
         });
         return true;
      }
      
      private static function proof(p:Object, s:Object, win:int) : Object
      {
         var q:Object = query(p,s,{
            "win":win,
            "maxCombo":int(model().hitComboMax),
            "killMonsterCnt":int(model().killMonsterCnt),
            "useMagicWeaponCnt":int(model().useMagicWeaponCnt)
         });
         var alive:Boolean = false;
         var other:int = 0;
         var dead:Boolean = true;
         for each(var u:Object in p.users)
         {
            if(u)
            {
               if(u.isMe)
               {
                  if(!u.isDie)
                  {
                     alive = true;
                  }
               }
               else
               {
                  other++;
                  if(!u.isDie)
                  {
                     dead = false;
                  }
               }
            }
         }
         q.localAlive = alive ? 1 : 0;
         q.localOver = p.isOver ? 1 : 0;
         q.localTime = Number(p.time);
         q.localWin = p.isWin ? 1 : 0;
         q.localAllDead = model().getAllMonsterDead() ? 1 : 0;
         q.localOpponentCount = other;
         q.localOpponentsDead = dead ? 1 : 0;
         return q;
      }
      
      private static function drain(s:Object, success:Boolean) : void
      {
         var a:Array = s.waiters;
         s.waiters = [];
         for each(var fn:Function in a)
         {
            fn(success);
         }
      }
      
      private static function finish(p:Object, s:Object, win:int, done:Function = null) : void
      {
         var q:Object;
         if(!live(p,s))
         {
            return;
         }
         if(done != null)
         {
            s.waiters.push(done);
         }
         if(s.pending)
         {
            return;
         }
         if(s.settled)
         {
            drain(s,true);
            return;
         }
         s.pending = true;
         q = win == 1 ? proof(p,s,1) : query(p,s,{"win":0});
         if(win == 1 && int(p.Config.countdownMode) == 1 && Number(q.localTime) > 0)
         {
            s.pending = false;
            drain(s,false);
            return;
         }
         request("scene.demonTowerHandler.endChallenge",q,function(r:Object):void
         {
            s.pending = false;
            if(!r.localTowerAttempt || r.localTowerAttempt.id != s.session.id)
            {
               warn("镇妖塔结算回执不匹配");
               drain(s,false);
               return;
            }
            s.settled = true;
            s.won = int(r.win) == 1;
            if(s.won && !s.baseApplied)
            {
               s.baseApplied = true;
               tower().addDrops(r.give is Array ? r.give : []);
            }
            drain(s,true);
         },function(r:Object = null):void
         {
            s.pending = false;
            warn(r && (r.error || r.msg) ? String(r.error || r.msg) : "结算暂未确认，可再次传送或退出重试");
            drain(s,false);
         },function():Boolean
         {
            return live(p,s);
         });
      }
      
      public static function goal(win:int) : Boolean
      {
         var p:Object = null;
         p = battle();
         var s:Object = state(p);
         if(!isTower(p))
         {
            return false;
         }
         if(!live(p,s))
         {
            warn("本场镇妖塔记录缺失，请退出重开");
            return true;
         }
         finish(p,s,win);
         return true;
      }
      
      public static function transition(notification:Object, resume:Function) : Boolean
      {
         var p:Object = battle();
         var s:Object = state(p);
         if(!isTower(p) || !notification || int(notification.getBody().type) != 6)
         {
            return false;
         }
         if(p.save.localTowerTransitionOnce)
         {
            p.save.localTowerTransitionOnce = false;
            return false;
         }
         if(!live(p,s))
         {
            warn("本场镇妖塔记录缺失，不能进入下一场");
            return true;
         }
         finish(p,s,1,function(ok:Boolean):void
         {
            if(ok && live(p,s) && s.won)
            {
               p.save.localTowerTransitionOnce = true;
               resume(notification);
            }
            else if(ok)
            {
               warn("本场未通关，请返回镇妖塔面板");
            }
         });
         return true;
      }
      
      public static function mission(notification:Object, resume:Function) : Boolean
      {
         var won:Boolean;
         var p:Object = battle();
         var s:Object = state(p);
         if(!isTower(p))
         {
            return false;
         }
         if(p.save.localTowerMissionOnce)
         {
            p.save.localTowerMissionOnce = false;
            return false;
         }
         if(!live(p,s))
         {
            warn("本场镇妖塔记录缺失，请退出重开");
            return true;
         }
         won = Boolean(notification.getBody().win);
         finish(p,s,won ? 1 : 0,function(ok:Boolean):void
         {
            if(ok && live(p,s))
            {
               p.save.localTowerMissionOnce = true;
               resume(notification);
            }
         });
         return true;
      }
      
      public static function exit(p:Object, result:Object, done:Function) : Boolean
      {
         var s:Object;
         if(!isTower(p))
         {
            return false;
         }
         s = state(p);
         if(!live(p,s))
         {
            warn("镇妖塔退出记录不匹配，请重新进入存档");
            return true;
         }
         finish(p,s,0,function(ok:Boolean):void
         {
            if(ok && live(p,s))
            {
               p.isSettle = true;
               if(!s.won || int(s.session.room) == 5)
               {
                  launch = null;
               }
               done({"code":200});
            }
         });
         return true;
      }
      
      public static function claim(body:Object, complete:Function) : Boolean
      {
         var q:Object;
         var release:Function;
         var p:Object = battle();
         var s:Object = state(p);
         if(!isTower(p) || body && body.route && body.route != "scene.demonTowerHandler.getReward")
         {
            return false;
         }
         if(!live(p,s))
         {
            warn("拾取记录不匹配，请重新进入镇妖塔");
            return true;
         }
         q = query(p,s,{"index":int(body.index)});
         release = function(r:Object = null):void
         {
            if(body.callBack is Function)
            {
               body.callBack(r || {"code":400});
            }
            complete(r || {"code":400});
            warn(r && (r.error || r.msg) ? String(r.error || r.msg) : "拾取未确认，可再次拾取同一奖励");
         };
         request("scene.demonTowerHandler.getReward",q,function(r:Object):void
         {
            var receipt:String = String(r.localClaimReceipt);
            if(!receipt || receipt != s.session.id + "/" + int(body.index))
            {
               release({
                  "code":400,
                  "error":"拾取回执不匹配，请重新拾取"
               });
               return;
            }
            if(claimed[receipt])
            {
               r.give = [];
            }
            else
            {
               claimed[receipt] = true;
            }
            if(body.callBack is Function)
            {
               body.callBack(r);
            }
            complete(r);
         },release,function():Boolean
         {
            return live(p,s);
         });
         return true;
      }
      
      public static function chest(chest:Object, drop:Function, die:Function, setState:Function) : Boolean
      {
         var box:Object;
         var p:Object = battle();
         var s:Object = state(p);
         if(!isTower(p))
         {
            return false;
         }
         if(!live(p,s) || !s.won)
         {
            chest.ReSet();
            warn("请等待本场镇妖塔结算确认后打开额外宝箱");
            return true;
         }
         box = boxes[chest];
         if(!box)
         {
            box = {
               "index":++s.nextBox,
               "pending":false,
               "done":false
            };
            boxes[chest] = box;
         }
         if(box.pending || box.done)
         {
            return true;
         }
         box.pending = true;
         request("scene.demonTowerHandler.openTreasureDrop",query(p,s,{"localBox":int(box.index)}),function(r:Object):void
         {
            box.pending = false;
            box.done = true;
            setState(r.give && r.give.length ? "dead2" : "dead1");
            drop(r);
            die();
         },function(r:Object = null):void
         {
            box.pending = false;
            chest.ReSet();
            warn(r && (r.error || r.msg) ? String(r.error || r.msg) : "额外宝箱回复未确认，可以重新攻击本箱");
         },function():Boolean
         {
            return live(p,s);
         });
         return true;
      }
      
      public static function decorateRequest(req:Object) : void
      {
         var id:String;
         var called:Boolean;
         var o:Object;
         var normal:Function;
         var always:Function;
         if(!isLocal() || !req || req.route != "scene.demonTowerHandler.buyChallengeNum")
         {
            return;
         }
         req.param = meta(req.param || {});
         if(!req.param.localRequest)
         {
            req.param.localRequest = uid();
         }
         o = owner();
         id = rid();
         called = false;
         always = req.alwaycallBackFunc;
         normal = req.callBackFunc;
         req.alwaycallBackFunc = function(r:Object):void
         {
            if(!same(o,id) || called)
            {
               return;
            }
            if(!valid(r))
            {
               if(always != null)
               {
                  always(r);
               }
               return;
            }
            accept(r);
            spending(r);
            if(always != null)
            {
               always(r);
            }
         };
         req.callBackFunc = function(r:Object):void
         {
            if(called || !same(o,id) || !valid(r))
            {
               return;
            }
            called = true;
            accept(r);
            spending(r);
            if(normal != null)
            {
               normal(r);
            }
            manager().maxId = int(r.localDemonTower.unlockedGroup);
            notify("UPDATE_DATA");
         };
      }
      
      public static function skipEffect(vo:Object, icon:Boolean) : Boolean
      {
         if(!isLocal() || icon || !vo || !isTower(battle()))
         {
            return false;
         }
         var r:Object = cls("com.wdcgame.engine.managers.ResourceManager").getIns().getResourceByID(vo.config.resourceId);
         return r && /(^|[\\\/])(5019|5024|5050|5062|5063|5066|5072|5079|5086|5091|5094|5097|5137|5141|5174|5197|5198|5199|5200)\.swf(?:\?.*)?$/.test(String(r.getBuffBattleUrl()));
      }
   }
}

