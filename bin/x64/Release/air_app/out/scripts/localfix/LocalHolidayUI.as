package localfix
{
   import flash.display.DisplayObject;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Timer;
   import flash.utils.getDefinitionByName;
   import flash.utils.setTimeout;
   
   public final class LocalHolidayUI
   {
      
      private static const ROOT:String = "scene.localHolidayHandler.";
      
      private static const PIN:String = "0e2029aac50d1b1cf4ccbddde7944f5721a86929c6bad36912b222451861df10";
      
      private static var snapshot:Object;
      
      private static var snapshotOwner:Object;
      
      private static var snapshotRid:String;
      
      private static var view:Object;
      
      private static var operation:Object;
      
      private static var clock:Timer;
      
      private static var pulsePending:Boolean = false;
      
      private static var pulseSerial:int = 0;
      
      private static var serial:int = 0;
      
      private static var viewSerial:int = 0;
      
      private static var taskRows:Array = [];
      
      public function LocalHolidayUI()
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
         var m:Object = null;
         try
         {
            m = um();
            return m ? m.playerUserVo1 : null;
         }
         catch(e:Error)
         {
            var _loc4_:* = null;
         }
         return _loc4_;
      }
      
      private static function rid() : String
      {
         var id:Object = null;
         try
         {
            id = cls("modules.utils.Unify").rid;
            return id == null ? "" : String(id);
         }
         catch(e:Error)
         {
            var _loc4_:String = "";
         }
         return _loc4_;
      }
      
      private static function scene() : int
      {
         try
         {
            return int(um().currentSceneId);
         }
         catch(e:Error)
         {
            var _loc3_:int = -1;
         }
         return _loc3_;
      }
      
      private static function same(o:Object, id:String) : Boolean
      {
         return o != null && id != "" && owner() === o && rid() == id;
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
      
      private static function valid(r:Object) : Boolean
      {
         return owner() != null && rid() != "" && r && r.code == 200 && r.holidayWelfare && r.localHoliday && r.localHoliday.config == "0e2029aac50d1b1cf4ccbddde7944f5721a86929c6bad36912b222451861df10" && String(r.localHoliday.record) == rid() && String(r.localHoliday.token).length == 32 && r.localHoliday.tasks is Array;
      }
      
      private static function error(r:Object) : String
      {
         return r && (r.error || r.msg) ? String(r.error || r.msg) : "清禾回复未确认，请刷新；已保存的奖励记录会保留";
      }
      
      private static function resetOwner() : void
      {
         if(snapshot && !ready())
         {
            snapshot = null;
            taskRows = [];
         }
      }
      
      private static function accept(r:Object) : void
      {
         var vo:Object = null;
         var bm:Object = null;
         if(!valid(r) || ready() && int(r.localHoliday.revision) < int(snapshot.localHoliday.revision))
         {
            return;
         }
         snapshot = r;
         snapshotOwner = owner();
         snapshotRid = rid();
         taskRows = [];
         var C:Class = cls("com.ywxgame.models.vo.TaskDataVo") as Class;
         for each(var row:Object in r.localHoliday.tasks)
         {
            vo = new C();
            vo.buildFromObject({
               "id":int(row.id),
               "status":int(row.status),
               "taskClass":95,
               "progress":clone(row.progress)
            });
            taskRows.push(vo);
         }
         cls("com.ywxgame.models.manager.HWManager").getIns().initData(r);
         if(r.bag)
         {
            bm = cls("com.ywxgame.models.manager.BagModelManager").getIns();
            var type:String = bm.type;
            bm.initData(r.bag);
            bm.type = type || "equipment";
         }
         if(r.hasOwnProperty("ticket"))
         {
            um().getCurretPlayerInfo().ticket = Number(r.ticket);
         }
         refresh();
      }
      
      private static function startClock() : void
      {
         if(clock)
         {
            return;
         }
         clock = new Timer(20000);
         clock.addEventListener("timer",pulse);
         clock.start();
      }
      
      private static function pulse(e:TimerEvent = null) : void
      {
         var base:int;
         var o:Object;
         var id:String;
         var C:Class;
         var proxy:Object;
         var mine:int;
         var clear:Function;
         if(!isLocal())
         {
            return;
         }
         prune();
         if(!owner() || !rid() || operation || pulsePending)
         {
            return;
         }
         resetOwner();
         pulsePending = true;
         mine = ++pulseSerial;
         base = serial;
         o = owner();
         id = rid();
         C = cls("models.proxys.RequestProxy") as Class;
         proxy = new C();
         clear = function():void
         {
            if(mine == pulseSerial)
            {
               pulsePending = false;
            }
         };
         proxy.sendMessage("scene.localHolidayHandler.pulse",function(r:Object):void
         {
            if(mine != pulseSerial)
            {
               return;
            }
            clear();
            if(serial == base && same(o,id) && !operation && valid(r))
            {
               delete r.ticket;
               accept(r);
               notify("UPDATE_ITEM");
               notify("UPDATE_TASK");
               notify("UPDATE_MAIN");
            }
         },{
            "localRecord":id,
            "_localHolidayPass":true
         },function(r:Object):void
         {
            if(!r || r.code != 200)
            {
               clear();
            }
         },function(r:Object = null):void
         {
            clear();
         });
         setTimeout(function():void
         {
            if(mine == pulseSerial)
            {
               pulseSerial = pulseSerial + 1;
               pulsePending = false;
            }
         },10000);
      }
      
      private static function own() : Object
      {
         var op:Object = {
            "id":++serial,
            "owner":owner(),
            "rid":rid(),
            "view":view,
            "vs":viewSerial,
            "scene":scene()
         };
         operation = op;
         op.check = function():Boolean
         {
            return operation === op && serial == op.id && same(op.owner,op.rid) && view === op.view && viewSerial == op.vs && view && scene() == op.scene;
         };
         refresh();
         return op;
      }
      
      private static function prune() : void
      {
         if(operation && !operation.check())
         {
            operation = null;
            refresh();
         }
      }
      
      private static function release(op:Object) : void
      {
         if(operation === op)
         {
            operation = null;
            refresh();
         }
      }
      
      private static function send(kind:String, q:Object, ok:Function, fail:Function, guard:Function) : void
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
            if(!same(o,id) || !guard())
            {
               done = true;
               round = round + 1;
               prune();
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
            data._localHolidayPass = true;
            proxy.sendMessage("scene.localHolidayHandler." + kind,function(r:Object):void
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
      
      private static function query() : void
      {
         var op:Object;
         prune();
         if(!view || operation)
         {
            return;
         }
         op = own();
         view.loading = true;
         view.error = "";
         refresh();
         send("info",{"localRecord":rid()},function(r:Object):void
         {
            view.loading = false;
            release(op);
            updates();
         },function(r:Object = null):void
         {
            view.loading = false;
            view.error = error(r);
            release(op);
            warn(error(r));
         },op.check);
      }
      
      private static function onRefresh(e:MouseEvent) : void
      {
         query();
      }
      
      private static function updates() : void
      {
         notify("UPDATE_ITEM");
         notify("UPDATE_TASK");
         notify("UPDATE_MAIN");
         refresh();
      }
      
      public static function seed() : void
      {
         if(!isLocal())
         {
            return;
         }
         resetOwner();
         startClock();
         var data:Object = ready() ? snapshot.holidayWelfare : {
            "holidayMoney":0,
            "rewardHistory":{},
            "open":{1:1}
         };
         cls("com.ywxgame.models.manager.HWManager").getIns().initData({"holidayWelfare":data});
      }
      
      public static function normalize(data:Object) : Object
      {
         if(!isLocal())
         {
            return data;
         }
         data ||= {};
         if(!data.holidayWelfare)
         {
            data.holidayWelfare = {
               "holidayMoney":0,
               "rewardHistory":{},
               "open":{1:1}
            };
         }
         return data;
      }
      
      public static function bind(v:Object, time:TextField) : void
      {
         if(!isLocal())
         {
            return;
         }
         if(view)
         {
            view.time.removeEventListener("click",onRefresh);
         }
         operation = null;
         serial = serial + 1;
         view = {
            "v":v,
            "time":time,
            "owner":owner(),
            "rid":rid(),
            "loading":false,
            "error":""
         };
         viewSerial = viewSerial + 1;
         time.x = 195;
         time.y = 543;
         time.width = 585;
         time.height = 25;
         time.selectable = false;
         time.mouseEnabled = true;
         time.defaultTextFormat = new TextFormat("Microsoft YaHei",14,16773035,true,null,null,null,null,"center");
         time.addEventListener("click",onRefresh);
         query();
      }
      
      public static function unbind(v:Object) : void
      {
         if(view && view.v === v)
         {
            view.time.removeEventListener("click",onRefresh);
            view = null;
            viewSerial = viewSerial + 1;
            serial = serial + 1;
            operation = null;
         }
      }
      
      public static function refresh() : void
      {
         var b:Object = null;
         if(!isLocal() || !view || !same(view.owner,view.rid))
         {
            return;
         }
         var busy:Boolean = operation != null || view.loading || !ready();
         var v:Object = view.v;
         view.time.text = view.error ? "读取未确认，点击此处重试" : (view.loading ? "正在读取本档清禾盛典…" : "单机常驻 · 每日0点刷新 · 周任务及档位每档限领（点击刷新）");
         for each(var n:String in ["btnBuyMoney","btnBuyWelfare","btnGetReward"])
         {
            b = v.getBtn(n);
            if(b)
            {
               b.mouseEnabled = !busy;
               b.alpha = busy ? 0.5 : 1;
            }
         }
      }
      
      public static function tabs() : int
      {
         return 8;
      }
      
      public static function tasks() : Array
      {
         resetOwner();
         return ready() ? taskRows : [];
      }
      
      public static function task(id:int) : Object
      {
         for each(var v:Object in tasks())
         {
            if(int(v.id) == id)
            {
               return v;
            }
         }
         return null;
      }
      
      private static function row(id:int) : Object
      {
         if(!ready())
         {
            return null;
         }
         for each(var r:Object in snapshot.localHoliday.tasks)
         {
            if(int(r.id) == id)
            {
               return r;
            }
         }
         return null;
      }
      
      public static function resolve(id:int) : Object
      {
         var U:Object = null;
         U = cls("modules.utils.Unify");
         var vo:Object = U.vo(id,"HolidayWelfareTask");
         var seen:Object = {};
         while(vo && int(vo.nextTaskId) > 0 && ready() && snapshot.localHoliday.claimed[String(vo.id)] && !seen[String(vo.id)])
         {
            seen[String(vo.id)] = true;
            vo = U.vo(int(vo.nextTaskId),"HolidayWelfareTask");
         }
         return vo;
      }
      
      public static function item(vo:Object, get:SimpleButton, go:SimpleButton, txt:TextField, icon:DisplayObject, target:Object) : Boolean
      {
         if(!isLocal())
         {
            return false;
         }
         txt.defaultTextFormat = new TextFormat("Microsoft YaHei",14,6249989);
         var data:Object = vo ? row(int(vo.id)) : null;
         get.visible = false;
         go.visible = false;
         icon.visible = false;
         target["static"] = 1;
         if(!data)
         {
            txt.text = (vo ? vo.describe + "\n" : "") + "正在读取本档任务，请点击底部刷新";
            return true;
         }
         var value:int = int(data.progress[String(vo.targetId).split(";")[0]]);
         var needed:int = int(String(vo.targetNum).split(";")[0]);
         if(int(vo.taskType) == 27)
         {
            value /= 60;
            needed /= 60;
         }
         var reward:Object = cls("modules.utils.Unify").vo(vo.rewardId,"Reward");
         if(!data.enabled)
         {
            txt.text = vo.describe + "\n暂不可用：该进度尚未接入";
            txt.textColor = 10117704;
            return true;
         }
         txt.textColor = 6249989;
         txt.text = vo.describe + "\n" + (int(data.status) == 3 ? "已领取" : "进度：" + value + "/" + needed + "  积分+" + reward.count);
         if(int(data.status) == 3)
         {
            icon.visible = true;
            target["static"] = 3;
         }
         else if(int(data.status) == 2)
         {
            get.visible = true;
            get.mouseEnabled = operation == null;
            get.alpha = operation ? 0.5 : 1;
            target["static"] = 2;
         }
         else if(String(vo.openModule) != "-1")
         {
            go.visible = true;
            go.mouseEnabled = operation == null;
         }
         return true;
      }
      
      private static function callbacks(req:Object, r:Object) : void
      {
         if(!req)
         {
            return;
         }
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
      
      private static function mutate(kind:String, params:Object, req:Object = null) : void
      {
         var op:Object;
         var failure:Function;
         prune();
         if(!view || operation)
         {
            warn("请等待清禾读取或本次操作完成");
            return;
         }
         op = own();
         view.error = "";
         failure = function(r:Object = null):void
         {
            release(op);
            warn(error(r));
         };
         send("info",{"localRecord":rid()},function(r:Object):void
         {
            var m:Object = snapshot.localHoliday;
            var q:Object = clone(params);
            q.localRecord = rid();
            q.localOwner = m.owner;
            q.localConfig = "0e2029aac50d1b1cf4ccbddde7944f5721a86929c6bad36912b222451861df10";
            q.localToken = m.token;
            q.localDay = m.day;
            q.localRequest = uid();
            send(kind,q,function(result:Object):void
            {
               release(op);
               var safe:Object = clone(result);
               safe.give = [];
               safe.consume = [];
               if(kind == "task")
               {
                  safe.quest = row(int(q.id));
                  safe.newQuest = [];
               }
               callbacks(req,safe);
               accept(result);
               updates();
               if(!result.replayed && result.localGifts && result.localGifts.length)
               {
                  notify("CMD_SHOW_ITEM",{"give":result.localGifts});
               }
               if(result.localMessage)
               {
                  warn(String(result.localMessage));
               }
            },failure,op.check);
         },failure,op.check);
      }
      
      public static function bulk(type:int) : Boolean
      {
         if(!isLocal())
         {
            return false;
         }
         mutate(type == 2 ? "tasks" : "rewards",{});
         return true;
      }
      
      public static function button(name:String) : Boolean
      {
         if(!isLocal() || name != "btnGetReward")
         {
            return false;
         }
         bulk(1);
         return true;
      }
      
      public static function request(req:Object) : Boolean
      {
         if(!isLocal() || !req)
         {
            return false;
         }
         startClock();
         if(req.param && req.param._localHolidayPass)
         {
            return false;
         }
         var route:String = String(req.route);
         var q:Object = req.param || {};
         if(route == "scene.activityHandler.getHolidayWelfare")
         {
            mutate("reward",{"id":q.id},req);
            return true;
         }
         if(route == "scene.activityHandler.buyHolidayMoney")
         {
            mutate("levels",{"count":q.count},req);
            return true;
         }
         if(route == "scene.activityHandler.buyHolidayWelfare")
         {
            mutate("premium",{},req);
            return true;
         }
         var id:int = int(q.qId || q.id);
         if(route == "scene.questHandler.commitQuest" && id >= 9500000 && id < 9600000)
         {
            mutate("task",{"id":id},req);
            return true;
         }
         return false;
      }
   }
}

