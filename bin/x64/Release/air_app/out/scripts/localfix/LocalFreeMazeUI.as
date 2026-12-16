package localfix
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   import flash.utils.setTimeout;
   
   public final class LocalFreeMazeUI
   {
      
      private static const ROOT:String = "scene.localFreeMazeHandler.";
      
      private static const PIN:String = "67cfca2cfd5aa6bdc940698cae424d1bae3bde92546f28bfd593bd73e03d56e8";
      
      private static const ONLINE:String = "本批仅开放本档迷宫编辑与自测；玩家迷宫、上传、推荐、排行及联网奖励暂不可用";
      
      private static const SKINS:String = "迷宫皮肤仅有商店缩略图，缺少实际游玩贴图；本批使用原版默认地形，不开放购买";
      
      private static var who:Object;
      
      private static var record:String = "";
      
      private static var snapshot:Object;
      
      private static var operation:Object;
      
      private static var loading:Object;
      
      private static var homeHost:DisplayObjectContainer;
      
      private static var serial:int = 0;
      
      private static var generation:int = 0;
      
      private static var active:Boolean = false;
      
      private static var paused:Boolean = false;
      
      private static var dirty:Object = {};
      
      private static var recoveries:Object = {};
      
      private static var queries:Array = [];
      
      private static var unlocks:Array = [];
      
      public function LocalFreeMazeUI()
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
         try
         {
            return um().playerUserVo1;
         }
         catch(e:Error)
         {
            var _loc3_:* = null;
         }
         return _loc3_;
      }
      
      private static function rid() : String
      {
         var r:Object = null;
         try
         {
            r = cls("modules.utils.Unify").rid;
            return r == null ? "" : String(r);
         }
         catch(e:Error)
         {
            var _loc4_:String = "";
         }
         return _loc4_;
      }
      
      private static function same(o:Object, r:String) : Boolean
      {
         return o != null && owner() === o && r != "" && rid() == r;
      }
      
      private static function live() : Boolean
      {
         return same(who,record);
      }
      
      private static function notify(n:String, v:Object = null) : void
      {
         cls("com.wdcgame.frame.ApplicationFacade").getInstance().sendNotification(n,v);
      }
      
      private static function warn(s:String) : void
      {
         cls("modules.utils.CreateComponent").createAutoWarnBar(s);
      }
      
      private static function copy(v:Object) : Object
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
      
      private static function ready() : Boolean
      {
         return live() && snapshot != null;
      }
      
      private static function error(r:Object) : String
      {
         return r && (r.error || r.msg) ? String(r.error || r.msg) : "迷宫保存回复未确认；请保持当前存档，再点保存重试。未确认前请勿退出游戏";
      }
      
      private static function valid(r:Object) : Boolean
      {
         var i:int = 0;
         if(!live() || !r || r.code != 200 || !(r.data is Array) || r.data.length != 2 || !r.setting || !r.localFreeMaze || String(r.localFreeMaze.record) != record || r.localFreeMaze.config != "67cfca2cfd5aa6bdc940698cae424d1bae3bde92546f28bfd593bd73e03d56e8" || String(r.localFreeMaze.token).length != 32 || !isFinite(Number(r.yuanbao)) || Number(r.yuanbao) < 0 || !isFinite(Number(r.ticket)) || Number(r.ticket) < 0 || int(r.setting.pos) < 0 || int(r.setting.pos) > 1)
         {
            return false;
         }
         for(i = 0; i < 2; i++)
         {
            if(!r.data[i] || int(r.data[i].pos) != i || !r.data[i].hasOwnProperty("data"))
            {
               return false;
            }
         }
         return true;
      }
      
      private static function accept(r:Object) : Boolean
      {
         if(!valid(r) || snapshot && int(r.localFreeMaze.revision) < int(snapshot.localFreeMaze.revision))
         {
            return false;
         }
         var p:Object = um().getCurretPlayerInfo();
         if(!p || !("pointTicket" in p) || !("yuanbao" in p))
         {
            return false;
         }
         var next:Object = copy(r);
         var data:Object = copy(r.data);
         p.yuanbao = Number(r.yuanbao);
         p.pointTicket = Number(r.ticket);
         cls("modules.freeMaze.model.FMProxy").myInfoVo.data = data;
         snapshot = next;
         return true;
      }
      
      public static function start() : void
      {
         var u:Object = null;
         if(!isLocal())
         {
            u = cls("modules.freeMaze.utils.FMUnify");
            u.localData.initData(u.loadDataName);
            return;
         }
         if(!live())
         {
            who = owner();
            record = rid();
            snapshot = null;
            dirty = {};
            recoveries = {};
            operation = null;
            loading = null;
            queries = [];
            unlocks = [];
            paused = false;
         }
         active = true;
         generation = generation + 1;
         var C:Class = cls("modules.freeMaze.model.FMMyInfoVo") as Class;
         cls("modules.freeMaze.model.FMProxy").myInfoVo = new C();
         cls("modules.freeMaze.model.MazeDataManager").getIns().clearData();
      }
      
      public static function stop() : void
      {
         if(!isLocal())
         {
            return;
         }
         active = false;
         generation = generation + 1;
         queries = [];
         homeHost = null;
         loading = null;
         if(operation && !operation.busy)
         {
            warn(error(null));
         }
      }
      
      public static function drafts() : Object
      {
         if(!isLocal())
         {
            return cls("modules.freeMaze.utils.FMUnify").localData.readData;
         }
         var out:Object = {};
         if(!live())
         {
            return out;
         }
         if(snapshot)
         {
            for each(var row:Object in snapshot.data)
            {
               if(row.data != null)
               {
                  out[String(row.name)] = String(row.data);
               }
            }
         }
         for each(var d:Object in dirty)
         {
            out[String(d.name)] = String(d.data);
         }
         return out;
      }
      
      public static function writeDraft(name:String, data:Object) : void
      {
         var text:String = null;
         var m:Object = null;
         if(!isLocal())
         {
            cls("modules.freeMaze.utils.FMUnify").localData.writeData(name,data);
            return;
         }
         if(!live() || !active)
         {
            warn("迷宫编辑存档已变化，请重新打开入口");
            return;
         }
         try
         {
            text = String(data);
            var layout:Object = JSON.parse(text);
            var pos:int = int(layout.pos);
            if(!ready() || pos < 0 || pos > int(snapshot.setting.pos))
            {
               warn("本档迷宫数据尚未确认，请先重新打开入口");
               return;
            }
            dirty[String(pos)] = {
               "name":name,
               "data":text,
               "pos":pos,
               "version":++serial
            };
            m = cls("modules.freeMaze.model.MazeDataManager").getIns().getCurrMaze();
            if(m && int(m.pos) == pos)
            {
               m.name = name;
               m.data = text;
               m.isRelease = false;
            }
            paused = false;
            if(operation && !operation.busy)
            {
               attempt(operation);
            }
            else
            {
               pump();
            }
         }
         catch(e:Error)
         {
            warn("迷宫数据尚未生成，未保存；请先创建房间");
         }
      }
      
      public static function clearDrafts() : void
      {
         if(isLocal())
         {
            warn("迷宫按存档独立保存；需要重建时请使用编辑界面的重建按钮");
         }
         else
         {
            cls("modules.freeMaze.utils.FMUnify").localData.clear();
         }
      }
      
      public static function createNamed(v:Object, name:String, len:int) : Boolean
      {
         if(!isLocal())
         {
            return false;
         }
         name = name.replace(/^\s+|\s+$/g,"");
         if(!ready() || !active)
         {
            warn("请先重新打开本档迷宫入口");
            return true;
         }
         if(name.length < 1 || name.length > 10 || /[<>&\x00-\x1f]/.test(name))
         {
            warn("迷宫名称须为1到10个字，且不能含特殊控制字符");
            return true;
         }
         for each(var row:Object in snapshot.data)
         {
            if(int(row.pos) != len - 4 && String(row.name) == name)
            {
               warn("本档其他迷宫已使用这个名字");
               return true;
            }
         }
         var data:Object = v.getNewData(len);
         writeDraft(name,data);
         v.newDispatchEvent("CREATE_MAP_DATA",{
            "name":name,
            "data":data
         });
         return true;
      }
      
      public static function cleanMazes() : void
      {
         var i:int = 0;
         var m:Object = null;
         var d:Object = null;
         if(!isLocal() || !live())
         {
            return;
         }
         var mgr:Object = cls("modules.freeMaze.model.MazeDataManager").getIns();
         i = 0;
         while(i < int(mgr.mazeCount))
         {
            m = mgr.getMazeData(i);
            if(m)
            {
               m.isRelease = false;
               m.recommend = 0;
               d = dirty[String(i)];
               if(d)
               {
                  m.name = d.name;
                  m.data = d.data;
               }
            }
            i++;
         }
      }
      
      private static function callbacks(req:Object, r:Object) : void
      {
         if(!req)
         {
            return;
         }
         var safe:Object = copy(r);
         safe.give = [];
         safe.consume = [];
         var a:Function = req.alwaycallBackFunc;
         var f:Function = req.callBackFunc;
         if(a != null)
         {
            a(safe);
         }
         if(f != null)
         {
            f(safe);
         }
      }
      
      private static function stamp(q:Object) : Object
      {
         var m:Object = snapshot.localFreeMaze;
         q.localRecord = record;
         q.localOwner = m.owner;
         q.localConfig = "67cfca2cfd5aa6bdc940698cae424d1bae3bde92546f28bfd593bd73e03d56e8";
         q.localToken = m.token;
         q.localRevision = int(m.revision);
         q.localRequest = uid();
         return q;
      }
      
      private static function make(kind:String, q:Object, req:Object = null, version:int = 0) : Object
      {
         return {
            "kind":kind,
            "q":copy(q),
            "req":req,
            "owner":who,
            "rid":record,
            "generation":generation,
            "version":version,
            "busy":false,
            "round":0
         };
      }
      
      private static function pump() : void
      {
         var req:Object = null;
         if(!live() || operation || paused || !ready())
         {
            return;
         }
         var _loc4_:int = 0;
         var _loc3_:Object = dirty;
         for each(var d:Object in _loc3_)
         {
            operation = make("save",stamp({
               "pos":d.pos,
               "name":d.name,
               "data":d.data
            }),null,int(d.version));
            attempt(operation);
         }
         if(unlocks.length)
         {
            req = unlocks.shift();
            operation = make("unlock",stamp({}),req);
            attempt(operation);
         }
      }
      
      private static function load(req:Object) : void
      {
         var op:Object = {
            "owner":who,
            "rid":record,
            "generation":generation
         };
         loading = op;
         var C:Class = cls("models.proxys.RequestProxy") as Class;
         var p:Object = new C();
         p.sendMessage("scene.localFreeMazeHandler.info",function(r:Object):void
         {
            if(loading !== op || !active || !same(op.owner,op.rid) || int(op.generation) != generation)
            {
               return;
            }
            loading = null;
            if(valid(r) && snapshot && int(r.localFreeMaze.revision) < int(snapshot.localFreeMaze.revision))
            {
               r = copy(snapshot);
            }
            if(!accept(r))
            {
               warn(error(r));
               return;
            }
            callbacks(req,r);
            refreshRecovery();
            if(operation && !operation.busy)
            {
               warn(error(null));
            }
         },{
            "localRecord":record,
            "_localFreeMazePass":true
         },function(r:Object):void
         {
            if(loading === op && r && r.code != 200)
            {
               loading = null;
               warn(error(r));
            }
         },function(r:Object = null):void
         {
            if(loading === op)
            {
               loading = null;
               warn(error(r));
            }
         });
         setTimeout(function():void
         {
            if(loading === op)
            {
               loading = null;
               warn("读取本档迷宫未确认，请关闭后重新打开；未保存草稿会继续保留");
            }
         },10000);
      }
      
      private static function attempt(op:Object) : void
      {
         var tries:int;
         var done:Boolean;
         var eligible:Function;
         var fail:Function;
         var send:Function;
         if(operation !== op || op.busy || !same(op.owner,op.rid))
         {
            return;
         }
         op.busy = true;
         done = false;
         tries = 0;
         eligible = function(mine:int):Boolean
         {
            return !done && operation === op && same(op.owner,op.rid) && int(op.round) == mine;
         };
         fail = function(r:Object = null):void
         {
            var d:Object = null;
            if(done || operation !== op || !same(op.owner,op.rid))
            {
               return;
            }
            done = true;
            op.round++;
            op.busy = false;
            var definite:Boolean = r && r.hasOwnProperty("code") && int(r.code) >= 400 && int(r.code) < 500;
            if(definite)
            {
               if(op.kind == "save")
               {
                  d = dirty[String(op.q.pos)];
                  if(d)
                  {
                     recoveries[String(op.q.pos)] = copy(d);
                     delete dirty[String(op.q.pos)];
                  }
               }
               operation = null;
               queries = [];
               unlocks = [];
               paused = true;
               refreshRecovery();
            }
            warn(error(r));
         };
         send = function():void
         {
            var C:Class;
            var p:Object;
            var q:Object;
            var mine:int;
            if(done || operation !== op || !same(op.owner,op.rid))
            {
               return;
            }
            tries = tries + 1;
            mine = ++op.round;
            C = cls("models.proxys.RequestProxy") as Class;
            p = new C();
            q = copy(op.q);
            q._localFreeMazePass = true;
            p.sendMessage("scene.localFreeMazeHandler." + op.kind,function(r:Object):void
            {
               var d:Object = null;
               if(!eligible(mine))
               {
                  return;
               }
               if(!accept(r))
               {
                  fail(r);
                  return;
               }
               done = true;
               op.busy = false;
               operation = null;
               if(op.kind == "save")
               {
                  d = dirty[String(op.q.pos)];
                  if(d && int(d.version) == int(op.version))
                  {
                     delete dirty[String(op.q.pos)];
                     if(active && int(op.generation) == generation)
                     {
                        warn("本档迷宫已保存");
                     }
                  }
               }
               if(active && int(op.generation) == generation)
               {
                  callbacks(op.req,r);
               }
               if(op.kind == "unlock")
               {
                  notify("UPDATE_ITEM");
                  notify("UPDATE_MAIN");
               }
               pump();
            },q,function(r:Object):void
            {
               if(eligible(mine) && (!r || r.code != 200))
               {
                  fail(r);
               }
            },function(r:Object = null):void
            {
               if(Boolean(eligible(mine)))
               {
                  fail(r);
               }
            });
            setTimeout(function():void
            {
               if(!eligible(mine))
               {
                  return;
               }
               if(tries < 2)
               {
                  send();
               }
               else
               {
                  fail();
               }
            },10000);
         };
         send();
      }
      
      public static function request(req:Object) : Boolean
      {
         if(!isLocal() || !req || req.param && req.param._localFreeMazePass)
         {
            return false;
         }
         var route:String = String(req.route);
         if(route.indexOf("scene.userMazeHandler.") != 0)
         {
            return false;
         }
         if(!live() || !record)
         {
            warn("请先进入角色存档并打开造梦迷宫");
            return true;
         }
         var kind:String = route.substr("scene.userMazeHandler.".length);
         if(kind == "getMyUserMaze")
         {
            load(req);
            return true;
         }
         if(kind == "unlockPos")
         {
            if(!ready() || paused)
            {
               warn("请先保存或恢复未确认草稿，再解锁迷宫位置");
               return true;
            }
            unlocks.push(req);
            if(operation && !operation.busy)
            {
               attempt(operation);
            }
            else
            {
               pump();
            }
            return true;
         }
         warn(kind == "unlockSkin" || kind == "batchUnlockSkin" || kind == "buyItem" ? "迷宫皮肤仅有商店缩略图，缺少实际游玩贴图；本批使用原版默认地形，不开放购买" : "本批仅开放本档迷宫编辑与自测；玩家迷宫、上传、推荐、排行及联网奖励暂不可用");
         return true;
      }
      
      private static function find(p:DisplayObjectContainer, n:String) : DisplayObject
      {
         var i:int = 0;
         if(!p)
         {
            return null;
         }
         var d:DisplayObject = p.getChildByName(n);
         if(d)
         {
            return d;
         }
         for(i = 0; i < p.numChildren; i++)
         {
            if(p.getChildAt(i) is DisplayObjectContainer)
            {
               d = find(p.getChildAt(i) as DisplayObjectContainer,n);
               if(d)
               {
                  return d;
               }
            }
         }
         return null;
      }
      
      private static function missingItem(d:DisplayObject) : Boolean
      {
         var id:int = int(d.name.split("_")[1]);
         return id == 34000 || id == 35000;
      }
      
      public static function tool(p:DisplayObjectContainer) : void
      {
         var i:int = 0;
         var d:DisplayObject = null;
         var r:Rectangle = null;
         if(!isLocal() || !p)
         {
            return;
         }
         var box:DisplayObjectContainer = find(p,"toolContainer") as DisplayObjectContainer;
         if(!box)
         {
            return;
         }
         for(i = 0; i < box.numChildren; i++)
         {
            d = box.getChildAt(i);
            if(missingItem(d))
            {
               d.alpha = 0.35;
               r = d.getBounds(p);
               var t:TextField = new TextField();
               t.x = r.right - 12;
               t.y = r.top;
               t.width = 16;
               t.height = 20;
               t.mouseEnabled = t.selectable = false;
               t.defaultTextFormat = new TextFormat("Microsoft YaHei",16,14108453,true);
               t.text = "!";
               p.addChild(t);
            }
         }
      }
      
      public static function toolGate(p:DisplayObjectContainer, e:MouseEvent) : Boolean
      {
         var i:int = 0;
         var d:DisplayObject = null;
         if(!isLocal() || !p)
         {
            return false;
         }
         var box:DisplayObjectContainer = find(p,"toolContainer") as DisplayObjectContainer;
         if(!box)
         {
            return false;
         }
         for(i = 0; i < box.numChildren; i++)
         {
            d = box.getChildAt(i);
            if(missingItem(d) && d.hitTestPoint(e.stageX,e.stageY))
            {
               warn("该测试物件缺少原版地形素材，暂不可用");
               return true;
            }
         }
         return false;
      }
      
      private static function over(e:MouseEvent) : void
      {
         var d:DisplayObject = e.currentTarget as DisplayObject;
         cls("org.moon.TipsManager").getIns().showSimple(d.name == "btn_shop" || d.name == "btn_skin" ? "迷宫皮肤仅有商店缩略图，缺少实际游玩贴图；本批使用原版默认地形，不开放购买" : "本批仅开放本档迷宫编辑与自测；玩家迷宫、上传、推荐、排行及联网奖励暂不可用",d);
      }
      
      private static function out(e:MouseEvent) : void
      {
         cls("org.moon.TipsManager").getIns().removeTips();
      }
      
      private static function mark(p:DisplayObjectContainer, n:String) : void
      {
         var d:DisplayObject = find(p,n);
         if(!d)
         {
            return;
         }
         d.alpha = 0.5;
         d.addEventListener("mouseOver",over);
         d.addEventListener("mouseOut",out);
         var parent:DisplayObjectContainer = d.parent;
         if(!parent || parent.getChildByName("localFreeMaze_" + n))
         {
            return;
         }
         var r:Rectangle = d.getBounds(parent);
         var s:Sprite = new Sprite();
         s.name = "localFreeMaze_" + n;
         s.mouseEnabled = s.mouseChildren = false;
         s.x = r.right - 12;
         s.y = r.top;
         s.graphics.beginFill(14108453);
         s.graphics.drawCircle(7,7,7);
         s.graphics.endFill();
         var t:TextField = new TextField();
         t.width = 14;
         t.height = 19;
         t.y = -3;
         t.defaultTextFormat = new TextFormat("Microsoft YaHei",14,16773035,true,null,null,null,null,"center");
         t.text = "!";
         s.addChild(t);
         parent.addChild(s);
      }
      
      private static function refreshRecovery() : void
      {
         var d:Object = null;
         if(!homeHost || !active || !live())
         {
            return;
         }
         var old:DisplayObject = homeHost.getChildByName("localFreeMazeRecovery");
         if(old)
         {
            homeHost.removeChild(old);
         }
         var box:Sprite = new Sprite();
         box.name = "localFreeMazeRecovery";
         var y:int = 0;
         for(var key:String in recoveries)
         {
            d = recoveries[key];
            var t:TextField = new TextField();
            t.name = key;
            t.x = 30;
            t.y = 470 + y;
            t.width = 590;
            t.height = 29;
            t.selectable = false;
            t.background = true;
            t.backgroundColor = 16766068;
            t.defaultTextFormat = new TextFormat("Microsoft YaHei",15,6235914,true);
            t.text = "打开未保存草稿：" + d.name + "（位置" + (int(d.pos) + 1) + "，保存前可先检查）";
            t.addEventListener("click",recover);
            box.addChild(t);
            y += 31;
         }
         homeHost.addChild(box);
      }
      
      private static function recover(e:MouseEvent) : void
      {
         var key:String;
         if(!live() || !active || !ready())
         {
            return;
         }
         key = DisplayObject(e.currentTarget).name;
         if(!recoveries[key])
         {
            return;
         }
         if(operation)
         {
            warn("请先重试当前未确认的保存，再恢复其他草稿");
            return;
         }
         load({
            "callBackFunc":function(r:Object):void
            {
               openRecovery(key);
            },
            "alwaycallBackFunc":null
         });
      }
      
      private static function openRecovery(key:String) : void
      {
         var mgr:Object = null;
         var d:Object = recoveries[key];
         if(!d || !homeHost || operation)
         {
            return;
         }
         mgr = cls("modules.freeMaze.model.MazeDataManager").getIns();
         var m:Object = mgr.getMazeData(int(d.pos));
         if(!m || int(d.pos) > int(snapshot.setting.pos))
         {
            warn("该草稿位置尚未解锁");
            return;
         }
         m.isLock = false;
         m.name = d.name;
         m.data = d.data;
         m.isRelease = false;
         mgr.setCurrMaze(m);
         cls("modules.freeMaze.utils.FMConst").mazeName = d.name;
         dirty[key] = copy(d);
         delete recoveries[key];
         paused = true;
         refreshRecovery();
         Object(homeHost).newDispatchEvent("event-click",String(d.data));
         warn("已打开恢复草稿；点击保存会覆盖该位置的已存地图，请先检查");
      }
      
      public static function home(v:DisplayObjectContainer, p:DisplayObjectContainer) : void
      {
         if(!isLocal())
         {
            return;
         }
         homeHost = v;
         mark(p,"btn_rank");
         mark(p,"btn_shop");
         refreshRecovery();
      }
      
      public static function editor(v:DisplayObjectContainer, p:DisplayObjectContainer) : void
      {
         if(!isLocal())
         {
            return;
         }
         mark(p,"btn_recommend");
         mark(p,"btn_skin");
         var d:DisplayObject = find(p,"btn_upload");
         if(!d || d.parent.getChildByName("localFreeMazeSaveLabel"))
         {
            return;
         }
         var r:Rectangle = d.getBounds(d.parent);
         var t:TextField = new TextField();
         t.name = "localFreeMazeSaveLabel";
         t.x = r.left + 12;
         t.y = r.top + (r.height - 25) / 2;
         t.width = r.width - 24;
         t.height = 25;
         t.background = true;
         t.backgroundColor = 16766068;
         t.selectable = t.mouseEnabled = false;
         t.defaultTextFormat = new TextFormat("Microsoft YaHei",18,6235914,true,null,null,null,null,"center");
         t.text = "保存";
         d.parent.addChild(t);
      }
      
      public static function homeButton(n:String) : Boolean
      {
         if(!isLocal())
         {
            return false;
         }
         if(n == "btn_rank" || n == "btn_shop")
         {
            warn(n == "btn_shop" ? "迷宫皮肤仅有商店缩略图，缺少实际游玩贴图；本批使用原版默认地形，不开放购买" : "本批仅开放本档迷宫编辑与自测；玩家迷宫、上传、推荐、排行及联网奖励暂不可用");
            return true;
         }
         return false;
      }
      
      public static function editorButton(n:String, v:Object) : Boolean
      {
         if(!isLocal())
         {
            return false;
         }
         if(!live())
         {
            warn("迷宫编辑存档已变化，请重新打开入口");
            return true;
         }
         if(n == "btn_upload")
         {
            v.removeEditData();
            v.saveData();
            if(operation || paused)
            {
               warn("正在保存本档迷宫；回复未确认时请再点保存重试");
            }
            return true;
         }
         if(n == "btn_skin" || n == "btn_recommend")
         {
            warn(n == "btn_skin" ? "迷宫皮肤仅有商店缩略图，缺少实际游玩贴图；本批使用原版默认地形，不开放购买" : "本批仅开放本档迷宫编辑与自测；玩家迷宫、上传、推荐、排行及联网奖励暂不可用");
            return true;
         }
         if(n == "btn_close" || n == "btn_play" || n == "btn_playRecord")
         {
            v.saveData();
         }
         return false;
      }
   }
}

