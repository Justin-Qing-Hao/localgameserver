package localfix
{
   import flash.display.DisplayObjectContainer;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   import flash.utils.setTimeout;
   
   public final class LocalCyclicTrialUI
   {
      
      private static const PIN:String = "173379772ffee10073d21f8857965b88e58fb4f317143aa38db730a6a7c5dc8e";
      
      private static const ROOT:String = "scene.rebirthTowerHandler.";
      
      private static var snapshot:Object;
      
      private static var snapshotOwner:Object;
      
      private static var snapshotRid:String;
      
      private static var view:Object;
      
      private static var launch:Object;
      
      private static var operation:Object;
      
      private static var busy:Boolean = false;
      
      private static var serial:int = 0;
      
      private static var viewSerial:int = 0;
      
      public function LocalCyclicTrialUI()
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
      
      private static function activity() : Object
      {
         return cls("com.ywxgame.models.manager.ActivityManager").getIns();
      }
      
      private static function model() : Object
      {
         return cls("models.managers.BattleModelManager").getIns();
      }
      
      private static function battle() : Object
      {
         return model().levelInfo;
      }
      
      private static function state(p:Object) : Object
      {
         return p && p.save ? p.save.localCyclicTrial : null;
      }
      
      private static function cyclic(p:Object) : Boolean
      {
         return isLocal() && p && p.Config && int(p.Config.type) == 16;
      }
      
      private static function live(p:Object, s:Object) : Boolean
      {
         return s && p && !p.isOut && battle() === p && state(p) === s && same(s.owner,s.rid);
      }
      
      private static function warn(t:String) : void
      {
         cls("modules.utils.CreateComponent").createAutoWarnBar(t);
      }
      
      private static function notify(n:String, v:Object = null, t:String = null) : void
      {
         cls("com.wdcgame.frame.ApplicationFacade").getInstance().sendNotification(n,v,t);
      }
      
      private static function clone(v:Object) : Object
      {
         return JSON.parse(JSON.stringify(v));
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
      
      private static function selectedActor() : int
      {
         return cls("com.ywxgame.models.manager.SeverStoreManager").getIns().getIsJoin() == 1 ? 2 : 1;
      }
      
      private static function valid(r:Object) : Boolean
      {
         var m:Object = r ? r.localCyclicTrial : null;
         return r && r.code == 200 && m && m.owner && String(m.record) == rid() && m.config == "173379772ffee10073d21f8857965b88e58fb4f317143aa38db730a6a7c5dc8e" && String(m.token).length == 32 && r.rebirthTower && r.rebirthTower.reward && int(r.rebirthTower.cur) >= 0 && int(r.rebirthTower.cur) < 30 && int(m.cleared) >= 0 && int(m.cleared) <= 30;
      }
      
      private static function accept(r:Object) : void
      {
         var bm:Object = null;
         snapshot = r;
         snapshotOwner = owner();
         snapshotRid = rid();
         activity().updateCyclicTrial(r);
         if(r.bag)
         {
            bm = cls("com.ywxgame.models.manager.BagModelManager").getIns();
            var t:String = bm.type;
            bm.initData(r.bag);
            bm.type = t || "equipment";
         }
         refresh();
      }
      
      private static function stamp(q:Object) : Object
      {
         var m:Object = snapshot.localCyclicTrial;
         q.localOwner = m.owner;
         q.localToken = m.token;
         q.localConfig = "173379772ffee10073d21f8857965b88e58fb4f317143aa38db730a6a7c5dc8e";
         return q;
      }
      
      private static function session(p:Object, s:Object, q:Object) : Object
      {
         q.localOwner = s.run.owner;
         q.localConfig = "173379772ffee10073d21f8857965b88e58fb4f317143aa38db730a6a7c5dc8e";
         q.localAttempt = s.run.id;
         q.localActor = int(s.run.actor);
         q.localStage = int(s.run.stage);
         return q;
      }
      
      private static function error(r:Object) : String
      {
         return r && (r.error || r.msg) ? String(r.error || r.msg) : "试炼回复未确认，请重开面板；已保存进度会保留";
      }
      
      private static function release(op:Object, cancelled:Boolean = false) : void
      {
         if(op && op.state)
         {
            op.state.pending = false;
         }
         if(operation !== op)
         {
            return;
         }
         operation = null;
         busy = false;
         if(cancelled)
         {
            launch = null;
         }
         refresh();
      }
      
      private static function prune() : void
      {
         if(operation && !operation.check())
         {
            release(operation,true);
         }
      }
      
      private static function own(kind:String, p:Object, s:Object = null) : Object
      {
         var um:Object = cls("models.managers.UserModelManager").getIns();
         var op:Object = {
            "id":++serial,
            "owner":owner(),
            "rid":rid(),
            "kind":kind,
            "scene":p,
            "state":s,
            "sourceView":view,
            "sourceViewSerial":viewSerial,
            "town":um.getLastEnterTown(),
            "sceneId":int(um.currentSceneId),
            "wasOut":(p ? Boolean(p.isOut) : false)
         };
         op.check = function():Boolean
         {
            if(operation !== op || serial != op.id || !same(op.owner,op.rid))
            {
               return false;
            }
            if(kind == "begin" || kind == "end")
            {
               return live(p,s) && !s.settled;
            }
            if(battle() !== op.scene || um.getLastEnterTown() !== op.town || int(um.currentSceneId) != op.sceneId || p && Boolean(p.isOut) != op.wasOut)
            {
               return false;
            }
            return op.sourceView ? view === op.sourceView && viewSerial == op.sourceViewSerial : kind == "open" && cyclic(p) && s && s.settled && (op.wasOut || p.isSettle);
         };
         operation = op;
         busy = true;
         return op;
      }
      
      private static function send(route:String, q:Object, ok:Function, fail:Function, guard:Function = null, cancel:Function = null) : void
      {
         var o:Object = owner();
         var id:String = rid();
         var finished:Boolean = false;
         var round:int = 0;
         var tries:int = 0;
         var eligible:Function = function():Boolean
         {
            if(finished)
            {
               return false;
            }
            if(!same(o,id) || guard != null && !guard())
            {
               finished = true;
               round = round + 1;
               if(cancel != null)
               {
                  cancel();
               }
               return false;
            }
            return true;
         };
         var failure:Function = function(r:Object = null):void
         {
            if(!eligible())
            {
               return;
            }
            finished = true;
            round = round + 1;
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
            tries = tries + 1;
            mine = ++round;
            C = cls("models.proxys.RequestProxy") as Class;
            proxy = new C();
            data = clone(q);
            data._localCyclicPass = true;
            proxy.sendMessage(route,function(r:Object):void
            {
               if(!eligible() || mine != round)
               {
                  return;
               }
               if(!valid(r))
               {
                  failure(r);
                  return;
               }
               finished = true;
               round = round + 1;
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
      
      public static function bootstrap() : void
      {
         if(!isLocal())
         {
            return;
         }
         prune();
         if(!ready())
         {
            snapshot = null;
            launch = null;
            busy = false;
            serial = serial + 1;
         }
         if(!activity().cyclicTrial)
         {
            activity().updateCyclicTrial({"rebirthTower":{
               "cur":0,
               "score":0,
               "reward":{}
            }});
         }
      }
      
      private static function label(p:DisplayObjectContainer, name:String, x:Number, y:Number, w:Number, h:Number, text:String, size:int = 15) : void
      {
         var f:TextField = p.getChildByName(name) as TextField;
         if(!f)
         {
            f = new TextField();
            f.name = name;
            f.selectable = false;
            f.mouseEnabled = false;
            f.multiline = true;
            f.wordWrap = true;
            p.addChild(f);
         }
         f.x = x;
         f.y = y;
         f.width = w;
         f.height = h;
         f.defaultTextFormat = new TextFormat("Microsoft YaHei",size,13495543,true,null,null,null,null,"center");
         f.text = text;
      }
      
      public static function timeLabel(p:DisplayObjectContainer) : void
      {
         if(isLocal() && p)
         {
            label(p,"localCyclicPeriod",317,493,310,52,"单机常驻 · 不限次数 · 每次180秒\n排行、投票及回放暂不可用",14);
         }
      }
      
      public static function preview(p:DisplayObjectContainer, file:String) : Boolean
      {
         if(!isLocal())
         {
            return false;
         }
         if(file != "20jingmuan1.swf" && file != "20jingmuan2.swf" && file != "20jingmuan3.swf")
         {
            return false;
         }
         label(p,"localCyclicPreview",320,240,285,66,"本期展示动画缺失\n战斗使用原版井木犴素材",15);
         return true;
      }
      
      public static function bind(v:Object, p:Object, name:Object, fight:Object) : void
      {
         var mine:int;
         var s:Object;
         var q:Object;
         if(!isLocal())
         {
            return;
         }
         prune();
         view = {
            "v":v,
            "p":p,
            "name":name,
            "fight":fight,
            "owner":owner(),
            "rid":rid(),
            "loading":true
         };
         mine = ++viewSerial;
         prune();
         refresh();
         q = {"localRecord":rid()};
         s = state(battle());
         if(live(battle(),s))
         {
            q.localLiveAttempt = s.run.id;
         }
         send("scene.rebirthTowerHandler.getLocalInfo",q,function(r:Object):void
         {
            if(view && view.v === v)
            {
               view.loading = false;
               v.update();
               refresh();
            }
         },function(r:Object = null):void
         {
            if(view && view.v === v)
            {
               view.loadError = "读取未确认，请关闭面板后重开";
               warn(error(r));
               refresh();
            }
         },function():Boolean
         {
            return mine == viewSerial && view && view.v === v;
         });
      }
      
      public static function unbind(v:Object) : void
      {
         if(view && view.v === v)
         {
            view = null;
            viewSerial = viewSerial + 1;
            prune();
         }
      }
      
      public static function refresh() : void
      {
         var b:Object = null;
         var m:Object = null;
         var a:int = 0;
         if(!isLocal() || !view || !same(view.owner,view.rid))
         {
            return;
         }
         var v:Object = view.v;
         for each(var n:String in ["btnRank","btnVote","btnPlayCode"])
         {
            b = v.getBtn(n);
            if(b)
            {
               b.visible = false;
               b.mouseEnabled = false;
            }
         }
         if(!ready() || view.loading)
         {
            view.fight.text = view.loadError || "正在读取本档试炼进度…";
            v.buttonIsGray(v.getBtn("btnFight"),true);
            return;
         }
         m = snapshot.localCyclicTrial;
         var stage:int = int(m.stage);
         var d:Object = cls("models.vo.module.ItemVoManager").getIns().getLevelConfigVo(stage);
         v.dungeonId = stage;
         view.name.text = d.name;
         a = selectedActor();
         var u:Object = cls("models.managers.UserModelManager").getIns()[a == 2 ? "playerUserVo2" : "playerUserVo1"];
         var power:int = m.power ? int(m.power["p" + a]) : int(cls("com.ywxgame.models.manager.FightPowerManager").getIns().currentFightPrower);
         var message:String = m.gateError ? String(m.gateError) : (int(m.actor) > 0 && int(m.actor) != a ? "本期已选定" + m.actor + "P，不能切换出战方" : (!u || int(u.level) < 20 ? "出战角色需要20级" : (power < int(d.powerMin2) ? "需求战力：" + d.powerMin2 : "")));
         view.fight.text = message;
         v.buttonIsGray(v.getBtn("btnFight"),busy || message != "");
      }
      
      public static function canFight() : Boolean
      {
         if(!isLocal())
         {
            return true;
         }
         prune();
         refresh();
         return ready() && !busy && view && !view.loading && view.fight.text == "";
      }
      
      private static function recover(p:Object, message:String) : void
      {
         if(operation)
         {
            release(operation,true);
         }
         launch = null;
         busy = false;
         if(view)
         {
            view.v.removeCover();
         }
         notify("nfLoadingAssetscomplete");
         if(cyclic(p) && !p.isOut && battle() === p)
         {
            p.isSettle = true;
            cls("models.managers.CommandModelManager").exitBattle();
            cls("models.managers.CommandModelManager").gtoToLastTown(17);
         }
         warn(message);
         refresh();
      }
      
      private static function callbacks(req:Object, r:Object) : void
      {
         var always:Function = req.alwaycallBackFunc;
         var normal:Function = req.callBackFunc;
         if(always != null)
         {
            always(r);
         }
         if(normal != null)
         {
            normal(r);
         }
      }
      
      public static function request(req:Object) : Boolean
      {
         var p:Object;
         var s:Object;
         var q:Object;
         var route:String;
         var op:Object;
         var cancel:Function;
         var fail:Function;
         var alive:Boolean;
         var u:Object;
         var player:Object;
         if(!isLocal() || !req || String(req.route).indexOf("scene.rebirthTowerHandler.") != 0 || req.param && req.param._localCyclicPass)
         {
            return false;
         }
         prune();
         route = String(req.route);
         p = battle();
         s = state(p);
         if(route != "scene.rebirthTowerHandler.openChallenge" && route != "scene.rebirthTowerHandler.endChallenge" && route != "scene.rebirthTowerHandler.getReward")
         {
            warn("排行、投票及回放暂不可用");
            if(view)
            {
               view.v.removeCover();
            }
            return true;
         }
         if(!ready() || busy)
         {
            warn("请等待本档试炼记录读取完成，再次点击挑战");
            if(view)
            {
               view.v.removeCover();
            }
            return true;
         }
         op = own(route == "scene.rebirthTowerHandler.openChallenge" ? "open" : (route == "scene.rebirthTowerHandler.endChallenge" ? "end" : "reward"),p,s);
         cancel = function():void
         {
            release(op,true);
         };
         fail = function(r:Object = null):void
         {
            if(operation !== op)
            {
               return;
            }
            release(op,true);
            recover(route == "scene.rebirthTowerHandler.endChallenge" ? p : null,error(r));
         };
         if(route == "scene.rebirthTowerHandler.openChallenge")
         {
            q = stamp({
               "localStage":int(snapshot.localCyclicTrial.stage),
               "localActor":selectedActor(),
               "localRequest":uid()
            });
            model().buildMonsters(null);
            model().buildDrops(null);
            send(route,q,function(r:Object):void
            {
               release(op);
               var run:Object = r.localCyclicTrial.run;
               if(!run || run.status != "prepared" && run.status != "active" || run.request != q.localRequest || int(run.actor) != int(q.localActor) || int(run.stage) != int(q.localStage) || int(r.dungeonId) != int(run.stage) || !r.userdata || int(r.userdata.charId) != int(run.charId))
               {
                  recover(cyclic(p) ? p : null,"试炼开战回执无效，请从原版面板重开");
                  return;
               }
               launch = {
                  "owner":owner(),
                  "rid":rid(),
                  "run":run
               };
               callbacks(req,r);
            },function(r:Object = null):void
            {
               if(operation !== op)
               {
                  return;
               }
               release(op,true);
               recover(cyclic(p) ? p : null,error(r));
            },op.check,cancel);
         }
         else if(route == "scene.rebirthTowerHandler.getReward")
         {
            q = stamp({"id":int(req.param.id)});
            send(route,q,function(r:Object):void
            {
               release(op);
               delete r.give;
               callbacks(req,r);
               notify("UPDATE_ITEM");
               if(view)
               {
                  bind(view.v,view.p,view.name,view.fight);
               }
            },fail,op.check,cancel);
         }
         else
         {
            if(!live(p,s) || !s.begun)
            {
               recover(p,"本场试炼记录缺失，请从原版面板重开");
               return true;
            }
            u = s.boss;
            alive = false;
            for each(player in p.users)
            {
               if(player && player.isMe && !player.isDie && Number(player.hp) > 0)
               {
                  alive = true;
               }
            }
            q = session(p,s,{
               "bossHp":Number(req.param.bossHp),
               "localHasBoss":Boolean(u),
               "localBossId":(u ? int(u.charId) : 0),
               "localBossHp":(u ? Number(u.hp) : 0),
               "localBossMax":(u ? Number(u.allhpMax) : 1),
               "localBossDead":(u ? Boolean(u.isDie) || Number(u.hp) <= 0 : false),
               "localAlive":alive,
               "localTime":Number(p.time)
            });
            send(route,q,function(r:Object):void
            {
               release(op);
               s.settled = true;
               s.win = int(r.win) == 1;
               p.isSettle = true;
               if(Number(req.param.bossHp) == 0 && !s.win)
               {
                  recover(p,"本次未满足存活且限时内击败BOSS的条件，已保留成绩");
                  return;
               }
               callbacks(req,r);
            },fail,op.check,cancel);
         }
         refresh();
         return true;
      }
      
      public static function begin(p:Object, resume:Function) : Boolean
      {
         var s:Object;
         var op:Object;
         if(!cyclic(p))
         {
            return false;
         }
         prune();
         s = state(p);
         if(p.isOut || battle() !== p || s && (!live(p,s) || s.settled))
         {
            return true;
         }
         if(s && s.begun)
         {
            return false;
         }
         if(s && s.pending)
         {
            return true;
         }
         if(!launch || !same(launch.owner,launch.rid) || !ready() || int(launch.run.stage) != int(p.Config.id))
         {
            recover(p,"试炼准备记录缺失，请从原版面板重开");
            return true;
         }
         s = {
            "owner":owner(),
            "rid":rid(),
            "run":clone(launch.run),
            "begun":false,
            "pending":true,
            "boss":null,
            "settled":false
         };
         p.save.localCyclicTrial = s;
         op = own("begin",p,s);
         send("scene.rebirthTowerHandler.beginLocalChallenge",session(p,s,{}),function(r:Object):void
         {
            release(op);
            if(!r.localCyclicTrial.run || r.localCyclicTrial.run.id != s.run.id || r.localCyclicTrial.run.status != "active")
            {
               recover(p,"试炼开战确认失败，请重开");
               return;
            }
            s.run = r.localCyclicTrial.run;
            s.begun = true;
            resume();
         },function(r:Object = null):void
         {
            if(operation !== op)
            {
               return;
            }
            release(op,true);
            recover(p,error(r));
         },op.check,function():void
         {
            release(op,true);
         });
         return true;
      }
      
      public static function boss(u:Object) : void
      {
         var p:Object = null;
         p = battle();
         var s:Object = state(p);
         if(!cyclic(p) || !live(p,s) || !u)
         {
            return;
         }
         var row:Object = cls("models.managers.CGModelManager").getIns().getConfigVoByIdLocal(p.Config.id,"MonsterCyclicTrial","1");
         if(row && int(u.charId) == int(row.monsterId))
         {
            s.boss = u;
         }
      }
   }
}

