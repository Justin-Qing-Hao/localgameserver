package localfix
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   import flash.utils.setTimeout;
   
   public final class LocalDailyFourUI
   {
      
      private static const PIN:String = "504f9b6c1e58a867d2d59af364179bff0a418dca90e964f56f6b9cc581717c0b";
      
      private static const ROOT:String = "scene.localDailyFourHandler.";
      
      private static var snapshot:Object;
      
      private static var snapshotOwner:Object;
      
      private static var snapshotRid:String;
      
      private static var view:Object;
      
      private static var room:Object;
      
      private static var launch:Object;
      
      private static var operation:Object;
      
      private static var serial:int = 0;
      
      private static var viewSerial:int = 0;
      
      private static var busy:Boolean = false;
      
      public function LocalDailyFourUI()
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
      
      private static function um() : Object
      {
         return cls("models.managers.UserModelManager").getIns();
      }
      
      private static function owner() : Object
      {
         return um().playerUserVo1;
      }
      
      private static function rid() : String
      {
         return String(cls("modules.utils.Unify").rid);
      }
      
      private static function same(o:Object, id:String) : Boolean
      {
         return owner() === o && rid() == id;
      }
      
      private static function battle() : Object
      {
         return cls("models.managers.BattleModelManager").getIns().levelInfo;
      }
      
      private static function model() : Object
      {
         return cls("models.managers.BattleModelManager").getIns();
      }
      
      private static function state(p:Object) : Object
      {
         return p && p.save ? p.save.localTenFight : null;
      }
      
      private static function ten(p:Object) : Boolean
      {
         return isLocal() && p && p.Config && int(p.Config.type) == 11 && int(p.Config.id) >= 1500101 && int(p.Config.id) <= 1500160;
      }
      
      private static function live(p:Object, s:Object) : Boolean
      {
         return ten(p) && !p.isOut && s && battle() === p && state(p) === s && same(s.owner,s.rid);
      }
      
      private static function ready() : Boolean
      {
         return snapshot && same(snapshotOwner,snapshotRid);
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
      
      private static function actor() : int
      {
         return cls("com.ywxgame.models.manager.SeverStoreManager").getIns().getIsJoin() == 1 ? 2 : 1;
      }
      
      private static function error(r:Object) : String
      {
         return r && (r.error || r.msg) ? String(r.error || r.msg) : "十绝阵回复未确认，请重开面板；已保存成绩会保留";
      }
      
      private static function valid(r:Object) : Boolean
      {
         var m:Object = r ? r.localDailyFour : null;
         return r && r.code == 200 && m && m.config == "504f9b6c1e58a867d2d59af364179bff0a418dca90e964f56f6b9cc581717c0b" && m.owner && String(m.record) == rid() && String(m.token).length == 32 && int(m.stage) >= 1500101 && int(m.stage) <= 1500160 && r.halo;
      }
      
      private static function accept(r:Object) : void
      {
         var bm:Object = null;
         if(ready())
         {
            if(!r.characters)
            {
               r.characters = snapshot.characters;
            }
            if(!r.localDailyFour.power)
            {
               r.localDailyFour.power = snapshot.localDailyFour.power;
            }
            if(!r.localDailyFour.hasOwnProperty("gateError"))
            {
               r.localDailyFour.gateError = snapshot.localDailyFour.gateError;
            }
         }
         snapshot = r;
         snapshotOwner = owner();
         snapshotRid = rid();
         cls("com.ywxgame.models.manager.HaloManager").getIns().initData(r);
         if(r.bag)
         {
            bm = cls("com.ywxgame.models.manager.BagModelManager").getIns();
            var t:String = bm.type;
            bm.initData(r.bag);
            bm.type = t || "equipment";
         }
         if(r.hasOwnProperty("ticket"))
         {
            um().getCurretPlayerInfo().ticket = Number(r.ticket);
         }
         refresh();
      }
      
      private static function stamp(q:Object) : Object
      {
         var m:Object = snapshot.localDailyFour;
         q.localOwner = m.owner;
         q.localToken = m.token;
         q.localConfig = "504f9b6c1e58a867d2d59af364179bff0a418dca90e964f56f6b9cc581717c0b";
         return q;
      }
      
      private static function session(run:Object, q:Object) : Object
      {
         q.localOwner = run.owner;
         q.localAttempt = run.id;
         q.localConfig = "504f9b6c1e58a867d2d59af364179bff0a418dca90e964f56f6b9cc581717c0b";
         q.localActor = int(run.actor);
         q.localSeat = int(run.seat);
         q.localStage = int(run.stage);
         return q;
      }
      
      private static function release(op:Object, cancelled:Boolean = false) : void
      {
         if(op && op.state)
         {
            op.state.pending = false;
         }
         if(operation === op)
         {
            operation = null;
            busy = false;
            refresh();
         }
         if(cancelled && op && op.kind == "start" && op.request && !op.cancelSent)
         {
            op.cancelSent = true;
            cancelStart(op);
         }
      }
      
      private static function prune() : void
      {
         if(operation && !operation.check())
         {
            release(operation,true);
         }
      }
      
      private static function own(kind:String, p:Object = null, s:Object = null) : Object
      {
         var op:Object = {
            "id":++serial,
            "owner":owner(),
            "rid":rid(),
            "kind":kind,
            "scene":p,
            "state":s,
            "view":view,
            "vs":viewSerial,
            "room":room,
            "seat":(room ? int(room.seat) : -1),
            "town":um().getLastEnterTown(),
            "sceneId":int(um().currentSceneId),
            "wasOut":(p ? Boolean(p.isOut) : false)
         };
         op.check = function():Boolean
         {
            if(operation !== op || serial != op.id || !same(op.owner,op.rid))
            {
               return false;
            }
            if(kind == "reward")
            {
               return live(p,s) && s.settled;
            }
            if(kind == "begin" || kind == "finish" || kind == "abandon")
            {
               return live(p,s) && !s.settled;
            }
            if(kind == "start" && (room !== op.room || !room || int(room.seat) != op.seat))
            {
               return false;
            }
            return view === op.view && viewSerial == op.vs && view && battle() === op.scene && um().getLastEnterTown() === op.town && int(um().currentSceneId) == op.sceneId && (!p || Boolean(p.isOut) == op.wasOut);
         };
         operation = op;
         busy = true;
         return op;
      }
      
      private static function cancelStart(old:Object) : void
      {
         var q:Object;
         var proxy:Object;
         var C:Class;
         var op:Object;
         if(!same(old.owner,old.rid))
         {
            return;
         }
         q = clone(old.request);
         q._localDailyFourPass = true;
         if(!view)
         {
            C = cls("models.proxys.RequestProxy") as Class;
            proxy = new C();
            proxy.sendMessage("scene.localDailyFourHandler.cancel",null,q);
            return;
         }
         view.loading = true;
         op = own("cancel",battle());
         refresh();
         send("scene.localDailyFourHandler.cancel",q,function(r:Object):void
         {
            release(op);
            if(view)
            {
               view.loading = false;
            }
            refresh();
         },function(r:Object = null):void
         {
            release(op);
            if(view)
            {
               view.loading = false;
               warn(error(r));
            }
            refresh();
         },op.check,function():void
         {
            release(op);
         });
      }
      
      private static function send(route:String, q:Object, ok:Function, fail:Function, guard:Function = null, cancel:Function = null) : void
      {
         var o:Object = owner();
         var id:String = rid();
         var done:Boolean = false;
         var round:int = 0;
         var tries:int = 0;
         var eligible:Function = function():Boolean
         {
            if(done)
            {
               return false;
            }
            if(!same(o,id) || guard != null && !guard())
            {
               done = true;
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
            done = true;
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
            data._localDailyFourPass = true;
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
               done = true;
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
      
      private static function callbacks(req:Object, r:Object) : void
      {
         var a:Function = req.alwaycallBackFunc;
         var n:Function = req.callBackFunc;
         if(a != null)
         {
            a(r);
         }
         if(r && r.code == 200 && n != null)
         {
            n(r);
         }
      }
      
      private static function defer(req:Object, r:Object) : void
      {
         var o:Object = owner();
         var id:String = rid();
         var v:Object = view;
         var vs:int = viewSerial;
         setTimeout(function():void
         {
            if(same(o,id) && view === v && viewSerial == vs)
            {
               callbacks(req,r);
               quietRoom();
            }
         },0);
      }
      
      private static function label(p:DisplayObjectContainer, name:String, x:Number, y:Number, w:Number, h:Number, text:String, size:int = 14) : void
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
         f.defaultTextFormat = new TextFormat("Microsoft YaHei",size,7423264,true,null,null,null,null,"center");
         f.text = text;
      }
      
      public static function bind(v:Object, p:Object, remain:Object) : void
      {
         var C:Class;
         var b:Sprite;
         var mine:int;
         if(!isLocal())
         {
            return;
         }
         prune();
         view = {
            "v":v,
            "p":p,
            "remain":remain,
            "owner":owner(),
            "rid":rid(),
            "loading":true
         };
         viewSerial = viewSerial + 1;
         prune();
         C = cls("flash.display.Sprite") as Class;
         b = new C();
         b.name = "localTenClaim";
         b.x = 662;
         b.y = 531;
         b.graphics.beginFill(16766315);
         b.graphics.drawRoundRect(0,0,105,27,6);
         b.graphics.endFill();
         label(b,"text",0,1,105,25,"补领奖励");
         b.buttonMode = true;
         b.addEventListener("click",onClaim);
         v.addChild(b);
         view.claim = b;
         v.getBtn("btnJoin").visible = false;
         label(v as DisplayObjectContainer,"localTenPolicy",365,499,410,25,"单人选择原版阵位；空席不计分，领奖后扣次数",13);
         refresh();
         mine = viewSerial;
         setTimeout(function():void
         {
            if(!view || viewSerial != mine || view.requested)
            {
               return;
            }
            var proxy:Object = cls("com.wdcgame.frame.ApplicationFacade").getInstance().retrieveProxy("TeamThreeProxy");
            if(proxy && "requestDungeonId" in proxy)
            {
               proxy.requestDungeonId();
            }
            else
            {
               view.loadError = "初始化未确认，请关闭后重开";
               refresh();
            }
         },20);
      }
      
      public static function unbind(v:Object) : void
      {
         if(view && view.v === v)
         {
            view = null;
            room = null;
            viewSerial = viewSerial + 1;
            prune();
         }
      }
      
      public static function refresh() : void
      {
         var a:int = 0;
         if(!isLocal() || !view || !same(view.owner,view.rid))
         {
            return;
         }
         var v:Object = view.v;
         v.getBtn("btnJoin").visible = false;
         if(!ready() || view.loading)
         {
            view.remain.text = view.loadError || "正在读取本档阵位…";
            v.buttonIsGray(v.getBtn("btnCreate"),true);
            if(view.claim)
            {
               view.claim.visible = false;
            }
            return;
         }
         var m:Object = snapshot.localDailyFour;
         view.remain.text = "剩余奖励次数：" + m.remain;
         a = actor();
         var u:Object = um()[a == 2 ? "playerUserVo2" : "playerUserVo1"];
         var power:int = int(m.power ? int(m.power["p" + a]) : 0);
         var e:String = m.gateError ? String(m.gateError) : (!u ? "出战角色不存在" : (power < 480000 ? "十绝阵需要48万战力" : (m.pending ? "上一场奖励待领取" : (int(m.remain) <= 0 ? "奖励次数不足" : ""))));
         v.buttonIsGray(v.getBtn("btnCreate"),busy || e != "");
         if(view.claim)
         {
            view.claim.visible = Boolean(m.pending);
            view.claim.mouseEnabled = !busy;
            view.claim.alpha = busy ? 0.5 : 1;
         }
         v.getBtn("btn_add").visible = int(m.remain) < 5;
         label(v as DisplayObjectContainer,"localTenStatus",365,473,410,23,e,13);
      }
      
      public static function preview(p:DisplayObjectContainer, file:String) : Boolean
      {
         if(!isLocal() || file == "huo_V199.swf")
         {
            return false;
         }
         var target:DisplayObjectContainer = p["animation"] as DisplayObjectContainer;
         if(target)
         {
            label(target,"localTenPreview",0,0,350,240,"本主题展示动画缺失\n可在原版阵位界面选择三种挑战",15);
         }
         else
         {
            label(p,"localTenPreview",365,190,390,95,"本主题展示动画缺失\n三种原版战斗模式可用",15);
         }
         return true;
      }
      
      private static function quietRoom() : void
      {
         var m:Object;
         var facade:Object;
         var v:Object;
         var walk:* = function(p:DisplayObjectContainer):void
         {
            var i:int = 0;
            var d:DisplayObject = null;
            for(i = 0; i < p.numChildren; i++)
            {
               d = p.getChildAt(i);
               if(d.name == "btnLog" || d.name == "btn_copy" || d.name == "btn_set")
               {
                  d.visible = false;
                  d.mouseEnabled = false;
               }
               else if(d is DisplayObjectContainer)
               {
                  walk(d as DisplayObjectContainer);
               }
            }
         };
         if(!view)
         {
            return;
         }
         facade = cls("com.wdcgame.frame.ApplicationFacade").getInstance();
         m = facade.retrieveMediator("TEAM_ROOM");
         if(!m)
         {
            return;
         }
         v = m.getViewer();
         if(!v)
         {
            return;
         }
         walk(v as DisplayObjectContainer);
      }
      
      private static function localRoom() : Object
      {
         var a:int = 0;
         a = actor();
         var p:Object = snapshot.characters ? snapshot.characters["p" + a] : null;
         if(!p)
         {
            return null;
         }
         p = clone(p);
         var id:Number = Number(um().getCurretPlayerInfo().uid);
         p.playerId = id;
         p.name = um().getCurretPlayerInfo().name || p.name || "本地玩家";
         p.rid = rid();
         p.status = 0;
         p.fightPower = snapshot.localDailyFour.power["p" + a];
         var seats:Array = [null,null,null];
         seats[0] = id;
         return {
            "roomId":"local-ten-" + snapshot.localDailyFour.token,
            "data":{
               "dungeonId":int(snapshot.localDailyFour.stage),
               "type":"halo"
            },
            "players":[p],
            "seating":seats,
            "actor":a,
            "seat":0,
            "owner":owner(),
            "rid":rid(),
            "lock":0,
            "fightPower":480000
         };
      }
      
      public static function request(req:Object) : Boolean
      {
         var q:Object;
         var route:String;
         var query:Object;
         var s:Object;
         var op:Object;
         var p:Object;
         var pos:int;
         var selected:Object;
         var startQ:Object;
         if(!isLocal() || !req || req.param && req.param._localDailyFourPass)
         {
            return false;
         }
         route = String(req.route);
         q = req.param || {};
         prune();
         if(route == "scene.haloHandler.getDungeonId")
         {
            if(!view)
            {
               return true;
            }
            view.requested = true;
            view.loading = true;
            refresh();
            op = own("info",battle());
            query = {"localRecord":rid()};
            s = state(battle());
            if(live(battle(),s))
            {
               query.localLiveAttempt = s.run.id;
            }
            send("scene.localDailyFourHandler.info",query,function(r:Object):void
            {
               release(op);
               view.loading = false;
               defer(req,r);
               refresh();
            },function(r:Object = null):void
            {
               release(op);
               if(view)
               {
                  view.loadError = "读取未确认，请关闭后重开";
                  refresh();
                  warn(error(r));
               }
            },op.check,function():void
            {
               release(op);
            });
            return true;
         }
         if(route == "scene.haloHandler.getHaloDungeonLog")
         {
            warn("单机仅有本档成绩，暂无线上队友记录");
            defer(req,{
               "code":400,
               "error":"线上队友记录暂不可用"
            });
            return true;
         }
         if(route == "scene.copyHandler.getHaloReward" && ten(battle()))
         {
            p = battle();
            s = state(p);
            if(!live(p,s) || !s.settled || busy)
            {
               warn("请等待本场十绝阵奖励确认");
               callbacks(req,{"code":400});
               return true;
            }
            op = own("reward",p,s);
            send("scene.localDailyFourHandler.claim",session(s.run,{}),function(r:Object):void
            {
               release(op);
               if(r.pendingError)
               {
                  warn(r.pendingError);
                  callbacks(req,{
                     "code":400,
                     "error":r.pendingError
                  });
               }
               else
               {
                  callbacks(req,r);
               }
            },function(r:Object = null):void
            {
               release(op);
               warn(error(r));
               callbacks(req,{
                  "code":400,
                  "error":error(r)
               });
            },op.check,function():void
            {
               release(op);
            });
            return true;
         }
         if(route == "scene.haloHandler.buyHaloRewardCnt")
         {
            if(!ready() || !view || view.loading || busy)
            {
               warn("请等待本档十绝阵读取完成");
               return true;
            }
            op = own("buy",battle());
            send("scene.localDailyFourHandler.buy",stamp({"localRequest":uid()}),function(r:Object):void
            {
               release(op);
               defer(req,r);
               notify("UPDATE_ITEM");
            },function(r:Object = null):void
            {
               release(op);
               warn(error(r));
            },op.check,function():void
            {
               release(op);
            });
            return true;
         }
         if(route.indexOf("room.waitingRoomHandler.") != 0)
         {
            return false;
         }
         if(route == "room.waitingRoomHandler.createWaitingRoom" && q.type == "halo")
         {
            if(!ready() || !view || view.loading || busy)
            {
               warn("请等待本档十绝阵读取完成");
               if(view)
               {
                  view.v.removeCover();
               }
               return true;
            }
            room = localRoom();
            if(!room)
            {
               warn("出战角色不存在");
               view.v.removeCover();
               return true;
            }
            defer(req,{
               "code":200,
               "room":room
            });
            return true;
         }
         if(!room || !same(room.owner,room.rid) || q.roomId != room.roomId)
         {
            return q.type == "halo" ? unavailable(req) : false;
         }
         if(route == "room.waitingRoomHandler.exitWaitingRoom")
         {
            room = null;
            prune();
            defer(req,{"code":200});
            return true;
         }
         if(route == "room.waitingRoomHandler.ping")
         {
            defer(req,{
               "code":200,
               "time":q.time,
               "roomId":room.roomId
            });
            return true;
         }
         if(route == "room.waitingRoomHandler.broadcastMessagePingTime")
         {
            defer(req,{"code":200});
            notify("onPingWaitingRoom",{
               "uid":um().getCurretPlayerInfo().uid,
               "time":0,
               "roomId":room.roomId
            });
            return true;
         }
         if(route == "room.waitingRoomHandler.changeSeat" || route == "room.waitingRoomHandler.swapSeat")
         {
            pos = route.indexOf("swapSeat") >= 0 ? int(q.bPos) : int(q.pos);
            if(pos < 0 || pos > 2)
            {
               warn("阵位无效");
               return true;
            }
            room.seat = pos;
            room.seating = [null,null,null];
            room.seating[pos] = room.players[0].playerId;
            prune();
            defer(req,{"code":200});
            notify("onPlayerChangeSeat",{
               "roomId":room.roomId,
               "seating":room.seating
            });
            quietRoom();
            return true;
         }
         if(route == "room.waitingRoomHandler.prepareCreateOnlineCopy")
         {
            if(!ready() || busy || !view || view.loading)
            {
               warn("请等待本档阵位准备完成");
               return true;
            }
            if(actor() != room.actor)
            {
               warn("出战角色已变化，请关闭后重新选择阵位");
               return true;
            }
            selected = room;
            op = own("start",battle());
            startQ = stamp({
               "localRequest":uid(),
               "localActor":int(room.actor),
               "localSeat":int(room.seat),
               "localStage":int(room.data.dungeonId)
            });
            op.request = clone(startQ);
            send("scene.localDailyFourHandler.start",startQ,function(r:Object):void
            {
               if(room !== selected || int(room.seat) != int(startQ.localSeat))
               {
                  release(op,true);
                  return;
               }
               release(op);
               var run:Object = r.localDailyFour.run;
               if(!run || run.request != startQ.localRequest || run.status != "prepared" && run.status != "active" || int(run.actor) != int(startQ.localActor) || int(run.seat) != int(startQ.localSeat) || int(run.stage) != int(startQ.localStage))
               {
                  warn("本场阵位准备回执无效，请重开面板");
                  return;
               }
               launch = {
                  "owner":owner(),
                  "rid":rid(),
                  "run":clone(run)
               };
               model().buildMonsters(null);
               model().buildDrops(null);
               cls("models.managers.CommandModelManager").goToBattle(int(run.stage),1,false,1,null);
            },function(r:Object = null):void
            {
               release(op);
               warn(error(r));
            },op.check,function():void
            {
               release(op,true);
            });
            return true;
         }
         return unavailable(req);
      }
      
      private static function unavailable(req:Object) : Boolean
      {
         warn("单机只开放本档单人阵位，联网房间暂不可用");
         if(view)
         {
            view.v.removeCover();
         }
         defer(req,{
            "code":400,
            "error":"联网房间暂不可用"
         });
         return true;
      }
      
      private static function onClaim(e:MouseEvent) : void
      {
         var op:Object;
         var run:Object;
         var p:Object;
         prune();
         if(!ready() || busy || !view || view.loading || !snapshot.localDailyFour.pending)
         {
            return;
         }
         p = battle();
         op = own("claim",p);
         run = snapshot.localDailyFour.run;
         send("scene.localDailyFourHandler.claim",session(run,{}),function(r:Object):void
         {
            release(op);
            notify("UPDATE_ITEM");
            if(r.pendingError)
            {
               warn(r.pendingError);
            }
            else
            {
               warn("上一场奖励已领取");
            }
            refresh();
         },function(r:Object = null):void
         {
            release(op);
            warn(error(r));
         },op.check,function():void
         {
            release(op);
         });
      }
      
      public static function configure(p:Object) : void
      {
         var selected:Object = null;
         if(!ten(p))
         {
            return;
         }
         if(!launch || !same(launch.owner,launch.rid) || int(launch.run.stage) != int(p.Config.id))
         {
            warn("十绝阵准备记录缺失，请返回原版入口");
            return;
         }
         var run:Object = clone(launch.run);
         for each(var u:Object in p.users)
         {
            if(u && int(u.ps) == int(run.actor))
            {
               selected = u;
            }
         }
         if(!selected)
         {
            warn("出战角色准备失败，请返回原版入口");
            return;
         }
         p.users.length = 1;
         p.users[0] = selected;
         selected.teamPs = int(run.seat);
         selected.isMe = true;
         selected.isNotJoinBattle = false;
         selected.haloState = 1;
         selected.haloResult = null;
         p.save.localTenFight = {
            "owner":owner(),
            "rid":rid(),
            "run":run,
            "pending":false,
            "begun":false,
            "settled":false
         };
         p.ServerRand = p.MyRand;
         p.preloadMonsterIds = [];
         var rows:Object = p.Config.preloadMonsterRes;
         if(rows is String)
         {
            rows = JSON.parse(String(rows));
         }
         for each(var row:Object in rows)
         {
            if(int(row.mRandom) != 1 || row.mIds.length != 1 || int(row.mNums[0]) != 1)
            {
               throw new Error("本关原版刷怪配置尚未支持");
            }
            p.addRandomMonsterBirth(int(row.birthId),int(row.mIds[0]));
            p.preloadMonsterIds.push(int(row.mIds[0]));
         }
         launch = null;
      }
      
      private static function recover(p:Object, msg:String) : void
      {
         if(operation)
         {
            release(operation);
         }
         launch = null;
         if(view)
         {
            view.v.removeCover();
         }
         notify("nfLoadingAssetscomplete");
         if(ten(p) && !p.isOut && battle() === p)
         {
            p.isSettle = true;
            cls("models.managers.CommandModelManager").exitBattle();
            cls("models.managers.CommandModelManager").gtoToLastTown();
         }
         warn(msg);
      }
      
      public static function create(p:Object) : Boolean
      {
         var s:Object;
         var op:Object;
         if(!ten(p))
         {
            return false;
         }
         prune();
         s = state(p);
         if(!live(p,s))
         {
            recover(p,"本场阵位未准备，请从十绝阵重新进入");
            return true;
         }
         if(s.begun)
         {
            notify("cmdCreateBattle",p);
            return true;
         }
         if(s.pending)
         {
            return true;
         }
         s.pending = true;
         op = own("begin",p,s);
         send("scene.localDailyFourHandler.begin",session(s.run,{}),function(r:Object):void
         {
            release(op);
            if(r.localDailyFour.run.id != s.run.id || r.localDailyFour.run.status != "active")
            {
               recover(p,"本场阵位未确认开战");
               return;
            }
            s.run = clone(r.localDailyFour.run);
            s.begun = true;
            notify("cmdCreateBattle",p);
         },function(r:Object = null):void
         {
            release(op);
            recover(p,error(r));
         },op.check,function():void
         {
            release(op);
         });
         return true;
      }
      
      public static function mission(n:Object, resume:Function) : Boolean
      {
         var s:Object;
         var result:Object;
         var u:Object;
         var q:Object;
         var op:Object;
         var p:Object = battle();
         if(!ten(p) || n.getType() == "onHaloResult")
         {
            return false;
         }
         prune();
         s = state(p);
         if(!live(p,s) || !s.begun)
         {
            recover(p,"本场十绝阵记录缺失");
            return true;
         }
         if(s.pending || s.settled)
         {
            return true;
         }
         u = p.users[0];
         result = u ? u.haloResult : null;
         q = session(s.run,{
            "localCompleted":Boolean(result),
            "win":(result ? Boolean(result.win) : false),
            "remainTime":(result ? Number(result.remainTime) : 0),
            "remainHpPercent":(result ? Number(result.remainHpPercent) : 0),
            "frame":(result ? Number(result.frame) : 0),
            "score":(result ? int(result.score) : 0)
         });
         if(!result)
         {
            recover(p,"原版阵位尚未生成完整结果，未扣次数");
            return true;
         }
         s.pending = true;
         op = own("finish",p,s);
         cls("com.wdcgame.engine.core.GameFrame").current.Stop();
         send("scene.localDailyFourHandler.finish",q,function(r:Object):void
         {
            release(op);
            s.settled = true;
            p.isSettle = true;
            var C:Class = cls("org.puremvc.as3.patterns.observer.Notification") as Class;
            resume(new C("cmdMissionComplete",{"message":r.message},"onHaloResult"));
            if(r.pendingError)
            {
               warn(r.pendingError);
            }
         },function(r:Object = null):void
         {
            release(op);
            recover(p,error(r));
         },op.check,function():void
         {
            release(op);
         });
         return true;
      }
      
      public static function exit(p:Object, result:Object, callback:Function) : Boolean
      {
         var s:Object;
         var op:Object;
         if(!ten(p))
         {
            return false;
         }
         prune();
         s = state(p);
         if(!s || !live(p,s))
         {
            return true;
         }
         if(s.settled)
         {
            return false;
         }
         if(s.pending)
         {
            return true;
         }
         s.pending = true;
         op = own("abandon",p,s);
         send("scene.localDailyFourHandler.abandon",session(s.run,{}),function(r:Object):void
         {
            release(op);
            s.settled = true;
            p.isSettle = true;
            callback(r);
         },function(r:Object = null):void
         {
            release(op);
            warn(error(r));
         },op.check,function():void
         {
            release(op);
         });
         return true;
      }
      
      public static function skipEffect(b:Object, icon:Boolean) : Boolean
      {
         if(!ten(battle()) || icon || !b)
         {
            return false;
         }
         var r:Object = cls("com.wdcgame.engine.managers.ResourceManager").getIns().getResourceByID(b.config.resourceId);
         return r && /(^|[\\\/])(5159|5202|5201|5072|5069|5040|5091)\.swf(?:\?.*)?$/.test(String(r.getBuffBattleUrl()));
      }
      
      public static function playerNumber(u:Object, n:int) : int
      {
         return ten(battle()) && u && u.isMe ? int(u.ps) : n;
      }
      
      public static function seatNumber(n:int) : int
      {
         var p:Object = null;
         p = battle();
         var s:Object = state(p);
         return ten(p) && s ? int(s.run.seat) + 1 : n;
      }
      
      public static function birthIndex(n:int) : int
      {
         var p:Object = null;
         p = battle();
         var s:Object = state(p);
         return ten(p) && s ? int(s.run.seat) : n;
      }
      
      public static function inactiveSeat(n:int) : Boolean
      {
         var p:Object = null;
         p = battle();
         var s:Object = state(p);
         return ten(p) && s && n != int(s.run.seat) + 1;
      }
      
      public static function hud(v:DisplayObjectContainer, getMc:Function, noSkill:Function) : Boolean
      {
         var p:Object = null;
         var u:Object = null;
         p = battle();
         var s:Object = state(p);
         if(!ten(p))
         {
            return false;
         }
         if(!s || p.users.length != 1 || !p.users[0])
         {
            return true;
         }
         u = p.users[0];
         var ps:int = int(u.ps);
         var index:int = ps - 1;
         var mc:Object = getMc("roleInfo" + ps);
         var C:Class = cls("viewers.container.uis.RoleInfoViewer") as Class;
         var bar:Object = new C(v,ps == 2 ? 940 - mc.width : 0,0,mc);
         bar.SetUserVo(u);
         bar.num = ps;
         C = cls("viewers.container.uis.RoleInfoViewerMediator") as Class;
         var med:Object = new C(cls("viewers.container.uis.RoleInfoViewerMediator").NAMES[index],bar);
         cls("com.wdcgame.frame.ApplicationFacade").getInstance().registerMediator(med);
         if(!noSkill(u))
         {
            mc = getMc("roleSkill" + ps);
            C = cls("viewers.container.uis.RoleSkillView") as Class;
            bar = new C(v,ps == 2 ? 656 : 0,520,mc);
            bar.SetUserVo(u);
            C = cls("viewers.container.uis.RoleSkillViewerMediator") as Class;
            med = new C(cls("viewers.container.uis.RoleSkillViewerMediator").NAMES[index],bar);
            cls("com.wdcgame.frame.ApplicationFacade").getInstance().registerMediator(med);
         }
         return true;
      }
      
      public static function rewardBack(r:Object, back:Function) : Boolean
      {
         var id:String;
         var gm:Object;
         var o:Object;
         var p:Object = battle();
         var s:Object = state(p);
         if(!ten(p) || !r || r.code != 200)
         {
            return false;
         }
         if(!valid(r) || !live(p,s) || !s.settled)
         {
            return true;
         }
         o = owner();
         id = rid();
         gm = cls("com.wdcgame.frame.ApplicationFacade").getInstance().retrieveMediator("GameOverMediator");
         warn("十绝阵奖励已领取");
         setTimeout(function():void
         {
            if(same(o,id) && live(p,s) && cls("com.wdcgame.frame.ApplicationFacade").getInstance().retrieveMediator("GameOverMediator") === gm)
            {
               back(null);
            }
         },2000);
         return true;
      }
   }
}

