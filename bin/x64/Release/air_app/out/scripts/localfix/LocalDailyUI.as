package localfix
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.InteractiveObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   import flash.utils.setTimeout;
   
   public final class LocalDailyUI
   {
      
      private static var anchor:DisplayObjectContainer;
      
      private static var panel:Sprite;
      
      private static var data:Object;
      
      private static var queuedTransition:Object;
      
      private static var nativeData:Object;
      
      private static var nativeStages:Object;
      
      private static var nativeOwner:Object;
      
      private static var nativePermit:Object;
      
      private static var nativeViewOwner:Object;
      
      private static var mode:int = 0;
      
      private static var group:int = 3;
      
      private static var page:int = 0;
      
      private static var epoch:int = 0;
      
      private static var busy:Boolean = false;
      
      private static var pendingId:int = 0;
      
      private static var pendingCost:int = 0;
      
      private static var activeId:int = 0;
      
      private static var nextId:int = 0;
      
      private static var pendingToken:String = "";
      
      private static var pendingDay:String = "";
      
      private static var session:String = "";
      
      private static var replayPending:Boolean = false;
      
      private static var replaySerial:int = 0;
      
      private static var nativeRid:String = "";
      
      private static var nativeName:String = "";
      
      private static var nativeEpoch:int = -1;
      
      private static var nativeBusy:Boolean = false;
      
      private static const FOREST_ASSET:String = "assets/module/forest_20261123_1.swf";
      
      private static var nativeBlockers:Array = [];
      
      private static const NATIVE_GRAY:Array = [0.3,0.59,0.11,0,0,0.3,0.59,0.11,0,0,0.3,0.59,0.11,0,0,0,0,0,1,0];
      
      public function LocalDailyUI()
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
      
      private static function proxy() : Object
      {
         var c:Class = cls("models.proxys.RequestProxy") as Class;
         return new c();
      }
      
      private static function player() : Object
      {
         return cls("modules.utils.Unify").player;
      }
      
      private static function facade() : Object
      {
         return cls("com.wdcgame.frame.ApplicationFacade").getInstance();
      }
      
      private static function alert(s:String) : void
      {
         cls("modules.utils.Unify").alert(0,s);
      }
      
      public static function bind(h:DisplayObjectContainer) : void
      {
         if(isLocal() && h && h.stage)
         {
            anchor = h;
         }
      }
      
      public static function interceptModule(name:String) : Boolean
      {
         if(!isLocal())
         {
            return false;
         }
         if(["dailyFight","timeBoat","btn_sgzz","nineTower","tenYama","treeKing","fuLuShou","btn_fls","forest"].indexOf(name) < 0)
         {
            if(nativeName)
            {
               epoch += 1;
               resetNative();
            }
            return false;
         }
         if(!anchor || !anchor.stage)
         {
            alert("请回主城后打开日常挑战");
            return true;
         }
         if(name == "timeBoat" || name == "btn_sgzz")
         {
            open(anchor,1);
            return true;
         }
         if(name == "dailyFight")
         {
            open(anchor,0);
            return true;
         }
         group = name == "forest" ? 25 : (name == "tenYama" ? 5 : (name == "treeKing" ? 7 : (name == "fuLuShou" || name == "btn_fls" ? 1 : 3)));
         openNative(anchor,nativeModule(group));
         return true;
      }
      
      public static function open(h:DisplayObjectContainer, index:int) : void
      {
         if(!isLocal() || !h || !h.stage)
         {
            return;
         }
         anchor = h;
         facade().sendNotification("CLOSE_MODULE");
         detach();
         if(index == 1)
         {
            cls("localfix.LocalBoatUI").open(h);
            return;
         }
         if(index == 0)
         {
            if(!showDailyMenu(h))
            {
               openNative(h,nativeModule(3));
            }
            return;
         }
         mode = index;
         panel = new Sprite();
         var p:Point = h.globalToLocal(new Point(h.stage.stageWidth / 2,h.stage.stageHeight / 2));
         panel.x = p.x - 450;
         panel.y = p.y - 248;
         h.addChild(panel);
         load();
      }
      
      public static function detach() : void
      {
         cls("localfix.LocalBoatUI").detach();
         epoch += 1;
         resetNative();
         busy = false;
         data = null;
         page = 0;
         if(panel && panel.parent)
         {
            panel.parent.removeChild(panel);
         }
         panel = null;
      }
      
      private static function text(x:Number, y:Number, w:Number, h:Number, t:String, size:int = 16, color:uint = 7025946, bold:Boolean = false) : void
      {
         var f:TextField = new TextField();
         f.x = x;
         f.y = y;
         f.width = w;
         f.height = h;
         f.multiline = true;
         f.wordWrap = true;
         f.selectable = false;
         f.mouseEnabled = false;
         f.defaultTextFormat = new TextFormat("Microsoft YaHei",size,color,bold);
         f.text = t;
         panel.addChild(f);
      }
      
      private static function button(x:Number, y:Number, w:Number, h:Number, t:String, cb:Function, enabled:Boolean = true, allowBusy:Boolean = false) : void
      {
         var f:TextField;
         var b:Sprite = new Sprite();
         b.x = x;
         b.y = y;
         b.graphics.lineStyle(1,12026179);
         b.graphics.beginFill(enabled ? 16765804 : 14206124);
         b.graphics.drawRoundRect(0,0,w,h,8);
         b.graphics.endFill();
         b.buttonMode = enabled;
         f = new TextField();
         f.y = 5;
         f.width = w;
         f.height = h - 3;
         f.multiline = true;
         f.wordWrap = true;
         f.selectable = false;
         f.mouseEnabled = false;
         f.defaultTextFormat = new TextFormat("Microsoft YaHei",15,enabled ? 6895637 : 8811613,true,null,null,null,null,"center");
         f.text = t;
         b.addChild(f);
         panel.addChild(b);
         if(enabled)
         {
            b.addEventListener("click",function(e:MouseEvent):void
            {
               e.stopImmediatePropagation();
               if(!busy || allowBusy)
               {
                  cb();
               }
            });
         }
      }
      
      private static function base() : void
      {
         while(panel.numChildren)
         {
            panel.removeChildAt(0);
         }
         panel.graphics.clear();
         panel.graphics.lineStyle(3,12158801);
         panel.graphics.beginFill(16768442);
         panel.graphics.drawRoundRect(0,0,900,496,15);
         panel.graphics.endFill();
         text(25,15,600,40,mode == 0 ? "日常挑战 · 单机版" : "时光之舟 · 单机版",26,7879961,true);
         button(785,17,90,34,"关闭",detach,true,true);
         button(675,17,95,34,"刷新",load);
      }
      
      private static function request(route:String, q:Object, grant:Boolean) : void
      {
         var p:Object;
         var owner:Object;
         var rid:String;
         var delivered:Boolean;
         var e:int;
         var same:Function;
         var fail:Function;
         if(busy || !panel)
         {
            return;
         }
         busy = true;
         e = epoch;
         p = proxy();
         owner = player();
         rid = String(cls("modules.utils.Unify").rid);
         delivered = false;
         same = function():Boolean
         {
            return player() === owner && String(cls("modules.utils.Unify").rid) == rid;
         };
         fail = function(r:Object = null):void
         {
            if(e != epoch || !same())
            {
               return;
            }
            busy = false;
            if(panel)
            {
               base();
               text(28,105,840,90,r && r.msg ? String(r.msg) : "读取失败，请重新打开或刷新。",19);
            }
         };
         p.sendMessage(route,function(r:Object):void
         {
            if(!same() || delivered)
            {
               return;
            }
            delivered = true;
            if(grant && r && r.code == 200)
            {
               p.updateSaveData(r);
            }
            if(r && r.code == 200)
            {
               owner.energy = r.energy;
               owner.sweepEnergy = r.sweepEnergy;
               facade().sendNotification("UPDATE_MONEY");
            }
            if(e != epoch)
            {
               return;
            }
            busy = false;
            if(!r || r.code != 200 || !r.groups)
            {
               fail(r);
               return;
            }
            data = r;
            render();
         },q,function(r:Object):void
         {
            if(!r || r.code != 200)
            {
               fail(r);
            }
         },fail);
      }
      
      private static function load() : void
      {
         if(panel && !data)
         {
            base();
            text(28,110,840,50,"正在读取本档次数与进度…",20);
         }
         request("scene.dailyHandler.getLocalDaily",{},false);
      }
      
      private static function rowGroup() : Object
      {
         for each(var g:Object in data.groups)
         {
            if(int(g.id) == group)
            {
               return g;
            }
         }
         return data.groups[0];
      }
      
      private static function render() : void
      {
         var g:Object;
         var fulu:Boolean;
         var rows:Array;
         var q:Object;
         var st:Object;
         var pages:int;
         var i:int;
         if(!panel || !data)
         {
            return;
         }
         base();
         if(mode == 1)
         {
            boat();
            return;
         }
         button(24,66,122,36,"九宫玄塔",function():void
         {
            group = 3;
            page = 0;
            render();
         });
         button(154,66,122,36,"十殿阎罗",function():void
         {
            group = 5;
            page = 0;
            render();
         });
         button(284,66,122,36,"天树王",function():void
         {
            group = 7;
            page = 0;
            render();
         });
         button(414,66,122,36,"福禄寿",function():void
         {
            group = 1;
            page = 0;
            render();
         });
         button(544,66,122,36,"神兽森林",function():void
         {
            group = 25;
            page = 0;
            render();
         });
         button(686,66,188,36,"时光之舟",function():void
         {
            mode = 1;
            page = 0;
            render();
         });
         g = rowGroup();
         fulu = group == 1 || group == 8 || group == 9;
         text(27,106,845,28,fulu ? "福、禄、寿各自计次；免费次数包含原配置中的 VIP 加成。" : "今日免费剩余 " + g.remaining + " / " + g.freeLimit + "；同玩法共用次数。",15,9389082,true);
         rows = [];
         for each(q in data.groups)
         {
            if(fulu ? q.category == "fulu" : int(q.id) == group)
            {
               for each(st in q.stages)
               {
                  rows.push({
                     "stage":st,
                     "rule":q
                  });
               }
            }
         }
         pages = Math.max(1,Math.ceil(rows.length / 5));
         page = Math.max(0,Math.min(page,pages - 1));
         i = 0;
         while(i < 5 && page * 5 + i < rows.length)
         {
            stageRow(rows[page * 5 + i].stage,rows[page * 5 + i].rule,140 + i * 50);
            i += 1;
         }
         text(26,397,650,25,fulu ? "限时积分决定30分钟祝福；额外挑战每项 200 点券。" : (group == 25 ? "灵宠装备与材料副本，不含捕宠；额外挑战 100 点券。" : "连续房间不重复扣次；额外挑战 " + g.cost + " 点券。"),14);
         button(695,396,42,30,"‹",function():void
         {
            var _loc2_:int = int(page - 1);
            page = _loc2_;
            render();
         },page > 0);
         text(754,400,70,25,page + 1 + " / " + pages,15);
         button(833,396,42,30,"›",function():void
         {
            var _loc2_:int = int(page + 1);
            page = _loc2_;
            render();
         },page + 1 < pages);
         text(26,437,847,49,"! 暂未接入：" + data.unsupported.join("、") + "。\n万象古树暂不可用；次数、进度与祝福按档保存，每日 0 点重置。",13,9201743);
      }
      
      private static function stageRow(st:Object, g:Object, y:int) : void
      {
         var prefix:String;
         panel.graphics.lineStyle(1,14003846);
         panel.graphics.beginFill(16772049);
         panel.graphics.drawRoundRect(24,y,852,48,7);
         panel.graphics.endFill();
         prefix = group == 3 ? (st.type == 8 ? "精英 · " : (st.type == 13 || st.type == 21 ? "" : "普通 · ")) : "";
         text(37,y + 4,245,25,prefix + st.name,16,6895637,true);
         text(37,y + 28,245,19,"关卡 " + st.id + " · " + (st.passed ? "已通关" : "尚未通关"),12);
         text(294,y + 12,410,31,st.locked ? String(st.locked) : "免费剩余 " + g.remaining + " / " + g.freeLimit + " · 可进入",14,st.locked ? 9859667 : 4092496);
         button(716,y + 7,146,34,g.remaining > 0 ? "开始挑战" : g.cost + "点券挑战",function():void
         {
            start(st,g);
         },!st.locked);
      }
      
      private static function start(st:Object, g:Object) : void
      {
         var owner:Object;
         var rid:String;
         var cost:int;
         var token:String;
         var day:String;
         var e:int;
         var enter:Function;
         if(busy)
         {
            return;
         }
         e = epoch;
         owner = player();
         rid = String(cls("modules.utils.Unify").rid);
         cost = g.remaining > 0 ? 0 : int(g.cost);
         token = String(data.token);
         day = String(data.day);
         enter = function():void
         {
            if(e != epoch || !panel || player() !== owner || String(cls("modules.utils.Unify").rid) != rid)
            {
               return;
            }
            busy = true;
            pendingId = int(st.id);
            pendingCost = cost;
            pendingToken = token;
            pendingDay = day;
            cls("models.managers.ModelManager").getCanIn(int(st.id),function(r:Object):void
            {
               if(e != epoch || player() !== owner || String(cls("modules.utils.Unify").rid) != rid)
               {
                  return;
               }
               busy = false;
               if(!r || r.code != 200)
               {
                  pendingId = 0;
                  return;
               }
               detach();
               cls("models.managers.CommandModelManager").goToBattle(int(st.id),owner.pMode,false,1,null);
            });
         };
         if(cost > 0)
         {
            proxy().againSure(0,"本次挑战消耗 " + cost + " 点券，进入成功时扣除。是否继续？",false).backFunction = enter;
         }
         else
         {
            enter();
         }
      }
      
      private static function giftText(items:Array) : String
      {
         var names:Object = {
            "exp":"经验",
            "spirit":"灵魂",
            "energy":"时光能量",
            "sweepEnergy":"速通能量"
         };
         var a:Array = [];
         for each(var x:Object in items)
         {
            a.push(names[x.subType] + " ×" + x.count);
         }
         return a.length ? a.join("    ") : "暂无待领取奖励";
      }
      
      private static function boat() : void
      {
         open(anchor,1);
      }
      
      private static function exchangeRow(g:Object, y:int) : void
      {
         var reason:String;
         text(27,y,640,24,g.name + "：" + g.exchangeCost + "能量 / 次，本周剩余 " + g.weekRemaining + " 次",17,7879961,true);
         reason = data.boatLocked ? String(data.boatLocked) : (g.exchangeLocked ? String(g.exchangeLocked) : (g.remaining >= g.freeLimit ? "免费次数已满，无需兑换" : (g.weekRemaining <= 0 ? "本周兑换次数已用完" : (data.energy < g.exchangeCost ? "时光能量不足" : "今日免费剩余 " + g.remaining + " / " + g.freeLimit))));
         text(27,y + 24,640,18,reason,12);
         button(708,y,164,36,"兑换 1 次",function():void
         {
            request("scene.dailyHandler.exchangeLocalCount",{
               "id":g.id,
               "token":data.token,
               "day":data.day
            },true);
         },!data.boatLocked && !g.exchangeLocked && g.remaining < g.freeLimit && g.weekRemaining > 0 && data.energy >= g.exchangeCost);
      }
      
      private static function claimGift(twice:int) : void
      {
         var e:int = epoch;
         var run:Function = function():void
         {
            if(e != epoch || !data)
            {
               return;
            }
            request("scene.dailyHandler.claimLocalTimeGift",{
               "double":twice,
               "token":data.token,
               "day":data.day
            },true);
         };
         if(twice)
         {
            proxy().againSure(0,"消耗 " + data.doubleCost + " 点券领取双倍离线礼包？",false).backFunction = run;
         }
         else
         {
            run();
         }
      }
      
      private static function nativeModule(id:int) : String
      {
         return id == 3 ? "nineTower" : (id == 5 ? "tenYama" : (id == 7 ? "treeKing" : (id == 25 || id == 27 ? "forest" : (id == 1 || id == 8 || id == 9 ? "fuLuShou" : ""))));
      }
      
      private static function nativeSame(e:int, owner:Object, rid:String) : Boolean
      {
         return e == epoch && player() === owner && String(cls("modules.utils.Unify").rid) == rid;
      }
      
      private static function nativeBattle() : Object
      {
         var manager:Object = cls("com.wdcgame.engine.core.GameFrame").battleModelManager;
         return manager ? manager.levelInfo : null;
      }
      
      private static function nativeValid() : Boolean
      {
         return isLocal() && Boolean(nativeData) && Boolean(nativeStages) && nativeSame(nativeEpoch,nativeOwner,nativeRid);
      }
      
      public static function nativeRemain(id:int) : int
      {
         if(!nativeValid() || !nativeStages[id])
         {
            return -1;
         }
         var row:Object = nativeStages[id];
         var group:Object = row.group;
         if(!group || int(group.remaining) < 0)
         {
            return -1;
         }
         return int(group.remaining);
      }
      
      public static function applyDailyCount(d:Object) : void
      {
         if(!nativeValid() || !d)
         {
            return;
         }
         var id:int = int(d.id);
         var row:Object = nativeStages[id];
         if(!row || !row.group)
         {
            return;
         }
         var group:Object = row.group;
         group.remaining = Math.max(0,int(group.freeLimit) - int(d.dailyCount));
      }
      
      private static function resetNative() : void
      {
         var life:Object = nativeViewOwner;
         nativeViewOwner = null;
         if(life)
         {
            life.cancelled = true;
            clearNativeWarning(life);
            releaseNativeView(life);
         }
         for each(var blocker:Sprite in nativeBlockers)
         {
            if(blocker.parent)
            {
               blocker.parent.removeChild(blocker);
            }
         }
         nativeBlockers = [];
         nativeData = null;
         nativeStages = null;
         nativeOwner = null;
         nativeRid = "";
         nativeName = "";
         nativeEpoch = -1;
         nativeBusy = false;
         nativePermit = null;
      }
      
      private static function nativeOwns(life:Object) : Boolean
      {
         return Boolean(life) && nativeViewOwner === life && !life.cancelled && nativeSame(int(life.epoch),life.owner,String(life.rid)) && (life.allowAutoClose || life.committed || !life.removed && life.view && life.view.stage);
      }
      
      private static function clearNativeWarning(life:Object) : void
      {
         var warning:Object = life.warning;
         life.warning = null;
         if(warning)
         {
            warning.backFunction = null;
            warning.cancelFunction = null;
            if(warning.parent)
            {
               warning.removeFromParent(true);
            }
         }
      }
      
      private static function releaseNativeView(life:Object) : void
      {
         if(life.close && life.onClose)
         {
            life.close.removeEventListener("click",life.onClose);
         }
         if(life.view && life.onRemoved)
         {
            life.view.removeEventListener("removedFromStage",life.onRemoved);
         }
         life.close = null;
         life.onClose = null;
         life.view = null;
         life.onRemoved = null;
      }
      
      private static function cancelNativeView(life:Object) : void
      {
         if(nativeViewOwner !== life || life.cancelled || life.committed)
         {
            return;
         }
         life.cancelled = true;
         epoch += 1;
         resetNative();
      }
      
      private static function bindNativeView(view:DisplayObjectContainer, panel:MovieClip, name:String) : void
      {
         var life:Object;
         if(name != nativeName)
         {
            return;
         }
         if(nativeViewOwner && nativeViewOwner.view === view)
         {
            return;
         }
         if(nativeViewOwner)
         {
            nativeViewOwner.cancelled = true;
            clearNativeWarning(nativeViewOwner);
            releaseNativeView(nativeViewOwner);
            nativeBusy = false;
         }
         life = {
            "view":view,
            "close":panel.getChildByName("btn_close"),
            "epoch":epoch,
            "owner":nativeOwner,
            "rid":nativeRid,
            "cancelled":false,
            "removed":false,
            "allowAutoClose":false,
            "committed":false,
            "warning":null
         };
         nativeViewOwner = life;
         life.onClose = function(event:MouseEvent):void
         {
            cancelNativeView(life);
         };
         life.onRemoved = function(event:Event):void
         {
            if(event.target !== view)
            {
               return;
            }
            life.removed = true;
            if(!life.allowAutoClose && !life.committed)
            {
               cancelNativeView(life);
               return;
            }
            releaseNativeView(life);
            if(life.committed && nativeViewOwner === life)
            {
               nativeViewOwner = null;
            }
         };
         if(life.close)
         {
            life.close.addEventListener("click",life.onClose,false,1000);
         }
         view.addEventListener("removedFromStage",life.onRemoved);
      }
      
      private static function showDailyMenu(h:DisplayObjectContainer) : Boolean
      {
         var button:DisplayObject;
         var _loc5_:Boolean;
         if(!h || !h.parent)
         {
            return false;
         }
         button = h.getChildByName("dailyFight");
         if(!button || !("openFightDaily" in Object(h.parent)))
         {
            return false;
         }
         try
         {
            Object(h.parent).openFightDaily(button);
            return true;
         }
         catch(error:Error)
         {
            _loc5_ = false;
         }
         return _loc5_;
      }
      
      private static function bindNativeAsset(name:String) : Boolean
      {
         if(name != "forest")
         {
            return true;
         }
         var asset:Object = cls("com.wdcgame.engine.managers.ResourceManager").getIns().getAssetVO("forest");
         if(!asset)
         {
            alert("森林资源配置缺失，请重新进入主城。");
            return false;
         }
         asset.url = String(cls("com.wdcgame.net.AssetsURL").PATH) + FOREST_ASSET;
         return true;
      }
      
      public static function openGroup(h:DisplayObjectContainer, id:int) : void
      {
         var name:String = nativeModule(id);
         if(!name)
         {
            alert("该日常玩法暂未接入");
            return;
         }
         group = id;
         openNative(h,name);
      }
      
      private static function openNative(h:DisplayObjectContainer, name:String) : void
      {
         var owner:Object;
         var rid:String;
         var e:int;
         if(!isLocal() || !h || !h.stage)
         {
            return;
         }
         if(!cls("models.GameData").playerIsInTown)
         {
            alert("请回主城后打开日常挑战");
            return;
         }
         detach();
         anchor = h;
         nativeName = name;
         nativeOwner = player();
         nativeRid = String(cls("modules.utils.Unify").rid);
         nativeEpoch = epoch;
         nativeBusy = true;
         pendingId = 0;
         pendingCost = 0;
         pendingToken = "";
         pendingDay = "";
         facade().sendNotification("CLOSE_MODULE");
         e = epoch;
         owner = nativeOwner;
         rid = nativeRid;
         readNative(e,owner,rid,function(r:Object):void
         {
            if(!nativeSame(e,owner,rid) || !anchor || !anchor.stage)
            {
               return;
            }
            nativeBusy = false;
            if(!bindNativeAsset(name))
            {
               return;
            }
            facade().sendNotification("CMD_CREATE_MODULE",null,name);
         });
      }
      
      private static function acceptNative(r:Object, e:int, owner:Object, rid:String) : void
      {
         var first:int = 0;
         var record:Object = null;
         nativeData = r;
         nativeStages = {};
         nativeOwner = owner;
         nativeRid = rid;
         nativeEpoch = e;
         var manager:Object = cls("models.vo.module.ItemVoManager").getIns();
         for each(var g:Object in r.groups)
         {
            first = 0;
            for each(var st:Object in g.stages)
            {
               nativeStages[int(st.id)] = {
                  "stage":st,
                  "group":g
               };
               record = manager.getLevelRecordById(int(st.id));
               if(!record && isBlessingEntry(int(st.id)))
               {
                  record = cls("com.wdcgame.engine.managers.LevelModelManager").getIns().setRecordById(int(st.id),false);
               }
               if(record)
               {
                  record.dailyCount = 0;
               }
               if(!first)
               {
                  first = int(st.id);
               }
            }
            if(first)
            {
               record = manager.getLevelRecordById(first);
               if(record)
               {
                  record.dailyCount = int(g.freeLimit) - int(g.remaining);
               }
            }
         }
         owner.energy = r.energy;
         owner.sweepEnergy = r.sweepEnergy;
         facade().sendNotification("UPDATE_MONEY");
      }
      
      private static function readNative(e:int, owner:Object, rid:String, done:Function, life:Object = null) : void
      {
         var p:Object = proxy();
         var delivered:Boolean = false;
         var oldBattle:Object = nativeBattle();
         var fail:Function = function(r:Object = null):void
         {
            if(delivered || !nativeSame(e,owner,rid) || life && !nativeOwns(life) || nativeBattle() !== oldBattle || !cls("models.GameData").playerIsInTown)
            {
               return;
            }
            delivered = true;
            nativeBusy = false;
            alert(r && r.msg ? String(r.msg) : "读取失败，请重新打开日常挑战。");
         };
         p.sendMessage("scene.dailyHandler.getLocalDaily",function(r:Object):void
         {
            if(delivered || !nativeSame(e,owner,rid) || life && !nativeOwns(life) || nativeBattle() !== oldBattle || !cls("models.GameData").playerIsInTown)
            {
               return;
            }
            delivered = true;
            if(!r || int(r.code) != 200 || !r.groups)
            {
               nativeBusy = false;
               alert(r && r.msg ? String(r.msg) : "读取失败，请重新打开日常挑战。");
               return;
            }
            acceptNative(r,e,owner,rid);
            done(r);
         },{},function(r:Object):void
         {
            if(!r || int(r.code) != 200)
            {
               fail(r);
            }
         },fail);
      }
      
      public static function nativeAllowed(id:int) : int
      {
         if(!nativeValid() || !nativeStages[id])
         {
            return -1;
         }
         return nativeStages[id].stage.locked ? 0 : 1;
      }
      
      public static function interceptNativeBattle(id:int, pMode:int, team:Boolean, count:int, extra:Object, ids:Array = null, cg:Boolean = false) : Boolean
      {
         if(!isLocal() || !target(id))
         {
            return false;
         }
         var p:Object = nativePermit;
         if(p && int(p.id) == id && nativeSame(int(p.epoch),p.owner,String(p.rid)))
         {
            nativePermit = null;
            return false;
         }
         if(pendingId == id && pendingToken && pendingDay || session && nextId == id)
         {
            return false;
         }
         if(!cls("models.GameData").playerIsInTown)
         {
            return false;
         }
         if((!nativeValid() || !nativeName) && !canRefreshEntry(id))
         {
            alert("请从日常挑战重新选择关卡");
            return true;
         }
         return prepareNative(id,[id,pMode,team,count,extra,ids,cg],true);
      }
      
      public static function nativeAgain(note:Object) : Boolean
      {
         var id:int = note ? int(note.getBody()) : 0;
         if(!isLocal() || !target(id) || !cls("models.GameData").playerIsInTown)
         {
            return false;
         }
         if((!nativeValid() || !nativeName) && !canRefreshEntry(id))
         {
            alert("请从日常挑战重新选择关卡");
            return true;
         }
         return prepareNative(id,[id,int(player().pMode),false,1,null,null,false],false);
      }
      
      private static function isBlessingEntry(id:int) : Boolean
      {
         return id == 200101 || id == 200201 || id == 200301;
      }

      private static function canRefreshEntry(id:int) : Boolean
      {
         return isBlessingEntry(id) || isYamaEntry(id) || isTreeEntry(id) || id >= 300101 && id <= 300113;
      }

      public static function sweepBlessing(id:int, done:Function) : void
      {
         var life:Object = nativeViewOwner;
         var shown:int = nativeRemain(id);
         if(nativeBusy || !isBlessingEntry(id) || nativeName != "fuLuShou" || !nativeOwns(life))
         {
            return;
         }
         nativeBusy = true;
         readNative(epoch,nativeOwner,nativeRid,function(r:Object):void
         {
            var row:Object = nativeStages[id];
            var price:int = 0;
            if(!row || row.stage.locked || nativeModule(int(row.group.id)) != "fuLuShou")
            {
               nativeBusy = false;
               alert(row ? String(row.stage.locked) : "该关卡暂未接入");
               return;
            }
            if(int(row.group.remaining) == 0)
            {
               // 原版按钮仅在面板显示次数用尽时才确认点券，刷新后不能把免费点击转为扣款。
               price = int(cls("models.vo.module.ItemVoManager").getIns().getLevelConfigVo(id).consume_count);
               if(shown != 0 || price <= 0 || price != int(row.group.cost))
               {
                  nativeBusy = false;
                  facade().sendNotification("UPDATE_NUM");
                  alert("挑战次数或价格已变化，请重新确认");
                  return;
               }
            }
            var release:Function = function(response:Object = null):void
            {
               if(nativeOwns(life))
               {
                  nativeBusy = false;
               }
            };
            proxy().sendMessage("scene.copyHandler.sweepBuffCopy",function(response:Object):void
            {
               if(player() === life.owner && String(cls("modules.utils.Unify").rid) == String(life.rid))
               {
                  release();
                  done(response);
               }
            },{"mid":id,"token":r.token,"day":r.day,"localDailyCost":price},release,release);
         },life);
      }

      private static function isTreeEntry(id:int) : Boolean
      {
         return id == 700101 || id == 700201 || id == 700301;
      }

      private static function isYamaEntry(id:int) : Boolean
      {
         return id >= 400101 && id <= 401501 && id % 100 == 1;
      }

      private static function prepareNative(id:int, args:Array, allowAutoClose:Boolean = false) : Boolean
      {
         var life:Object;
         var owner:Object;
         var rid:String;
         var oldBattle:Object;
         var e:int;
         if(nativeBusy)
         {
            return true;
         }
         if(!canRefreshEntry(id) && (!nativeValid() || !nativeStages[id] || nativeModule(int(nativeStages[id].group.id)) != nativeName))
         {
            alert("该分支暂未接入日常挑战");
            return true;
         }
         life = nativeViewOwner;
         if(!nativeOwns(life) || life.removed || !life.view || !life.view.stage)
         {
            alert("请重新打开日常挑战选择关卡");
            return true;
         }
         life.allowAutoClose = allowAutoClose;
         nativeBusy = true;
         e = epoch;
         owner = player();
         rid = String(cls("modules.utils.Unify").rid);
         oldBattle = nativeBattle();
         readNative(e,owner,rid,function(r:Object):void
         {
            var found:Object;
            var token:String;
            var day:String;
            var cost:int;
            var checked:Boolean;
            var admitting:Boolean;
            var enter:Function;
            var cancel:Function;
            var message:String;
            var warning:Object;
            if(!nativeSame(e,owner,rid) || !nativeOwns(life))
            {
               return;
            }
            found = nativeStages[id];
            if(!found || found.stage.locked || id >= 300101 && id <= 300113 && int(found.group.id) != (id == 300113 ? 27 : 25) || isYamaEntry(id) && int(found.group.id) != 5 || isTreeEntry(id) && int(found.group.id) != 7 || isBlessingEntry(id) && nativeModule(int(found.group.id)) != "fuLuShou")
            {
               nativeBusy = false;
               alert(found ? String(found.stage.locked) : "该关卡暂未接入");
               return;
            }
            cost = int(found.group.remaining) > 0 ? 0 : int(found.group.cost);
            if(isBlessingEntry(id) && cost > Number(owner.pointTicket))
            {
               nativeBusy = false;
               alert("点券不足，未扣次");
               return;
            }
            token = String(r.token);
            day = String(r.day);
            admitting = false;
            checked = false;
            enter = function():void
            {
               if(admitting || !nativeSame(e,owner,rid) || !nativeOwns(life) || nativeBattle() !== oldBattle || !cls("models.GameData").playerIsInTown || !nativeData || String(nativeData.token) != token || String(nativeData.day) != day)
               {
                  return;
               }
               life.warning = null;
               admitting = true;
               cls("models.managers.ModelManager").getCanIn(id,function(result:Object):void
               {
                  if(checked || !nativeSame(e,owner,rid) || !nativeOwns(life) || nativeBattle() !== oldBattle || !cls("models.GameData").playerIsInTown)
                  {
                     return;
                  }
                  checked = true;
                  nativeBusy = false;
                  if(!result || int(result.code) != 200 || result.canEnter === false)
                  {
                     return;
                  }
                  life.committed = true;
                  pendingId = id;
                  pendingCost = cost;
                  pendingToken = token;
                  pendingDay = day;
                  nativePermit = {
                     "id":id,
                     "epoch":e,
                     "owner":owner,
                     "rid":rid
                  };
                  nativeName = "";
                  facade().sendNotification("CLOSE_MODULE");
                  cls("models.managers.CommandModelManager").goToBattle.apply(null,args);
                  if(life.removed && nativeViewOwner === life)
                  {
                     nativeViewOwner = null;
                  }
               });
            };
            if(cost > 0)
            {
               cancel = function():void
               {
                  life.warning = null;
                  if(nativeSame(e,owner,rid) && nativeOwns(life))
                  {
                     nativeBusy = false;
                  }
               };
               message = "你确定花费" + cost + "点券再次挑战" + found.stage.name + "吗？";
               if(isBlessingEntry(id))
               {
                  message += "\n原有同类祝福将被本次结果替换。";
               }
               warning = proxy().againSure(0,message,false,cancel);
               life.warning = warning;
               warning.backFunction = enter;
               warning.cancelFunction = cancel;
            }
            else
            {
               enter();
            }
         },life);
         return true;
      }
      
      public static function nativeTreeClick(id:int) : Boolean
      {
         return nativeStageClick(id);
      }

      public static function nativeStageClick(id:int) : Boolean
      {
         if(!isLocal())
         {
            return false;
         }
         return prepareNative(id,[id,int(player().pMode),false,1,null,null,false],false);
      }
      
      public static function nativeNineState(item:Object) : Boolean
      {
         var b:Object;
         var mc:MovieClip;
         var stage:Object;
         var owner:Object;
         var rid:String;
         var e:int;
         var tip:Function;
         if(!nativeValid() || !item || !item.vo || nativeAllowed(int(item.vo.id)) < 0)
         {
            return false;
         }
         stage = nativeStages[int(item.vo.id)].stage;
         b = item.mcBtn;
         mc = b.buttonmc as MovieClip;
         if(mc["__dailyTip"])
         {
            mc.removeEventListener("mouseOver",mc["__dailyTip"]);
            delete mc["__dailyTip"];
         }
         mc.useHandCursor = !stage.locked;
         mc["icon"].filters = stage.locked ? [new ColorMatrixFilter(NATIVE_GRAY)] : [];
         if(stage.locked)
         {
            b.removeMouseDown();
            b.removeMouseOver();
            e = epoch;
            owner = nativeOwner;
            rid = nativeRid;
            tip = function(event:MouseEvent):void
            {
               if(nativeSame(e,owner,rid))
               {
                  cls("org.moon.TipsManager").getIns().showSimple(String(stage.locked),mc);
               }
            };
            mc["__dailyTip"] = tip;
            mc.addEventListener("mouseOver",tip);
         }
         return true;
      }
      
      public static function blockNativeDifficulty() : Boolean
      {
         return isLocal();
      }
      
      private static function nativeDisable(button:DisplayObject, message:String, tooltipCover:Boolean = true) : void
      {
         var bounds:Rectangle;
         var cover:Sprite;
         var parent:DisplayObjectContainer;
         if(!button || !button.parent)
         {
            return;
         }
         button.filters = [new ColorMatrixFilter(NATIVE_GRAY)];
         if(button is SimpleButton)
         {
            SimpleButton(button).enabled = false;
         }
         if(button is InteractiveObject)
         {
            InteractiveObject(button).mouseEnabled = false;
         }
         if(button is DisplayObjectContainer)
         {
            DisplayObjectContainer(button).mouseChildren = false;
         }
         if(!tooltipCover)
         {
            return;
         }
         parent = button.parent;
         bounds = button.getBounds(parent);
         cover = new Sprite();
         cover.x = bounds.x;
         cover.y = bounds.y;
         cover.visible = button.visible;
         cover.graphics.beginFill(0,0);
         cover.graphics.drawRect(0,0,bounds.width,bounds.height);
         cover.graphics.endFill();
         parent.addChild(cover);
         nativeBlockers.push(cover);
         cover.addEventListener("click",function(e:MouseEvent):void
         {
            e.stopImmediatePropagation();
            alert(message);
         });
         cover.addEventListener("mouseOver",function(e:MouseEvent):void
         {
            cls("org.moon.TipsManager").getIns().showSimple(message,cover);
         });
      }
      
      public static function decorateNative(view:Object, name:String) : void
      {
         var second:Boolean = false;
         // A quest or post-battle return can mount the panel before daily data is available.
         if((name == "tenYama" || name == "treeKing" || name == "forest" || name == "fuLuShou") && view && isLocal() && (!nativeValid() || nativeName != name))
         {
            epoch += 1;
            resetNative();
            nativeName = name;
            nativeOwner = player();
            nativeRid = String(cls("modules.utils.Unify").rid);
            nativeEpoch = epoch;
         }
         if((!nativeValid() && name != "tenYama" && name != "treeKing" && name != "forest" && name != "fuLuShou") || !view || !isLocal())
         {
            return;
         }
         var panel:MovieClip = view.getMainPanel() as MovieClip;
         if(!panel)
         {
            return;
         }
         if(["nineTower","tenYama","treeKing","fuLuShou","forest"].indexOf(name) >= 0)
         {
            bindNativeView(view as DisplayObjectContainer,panel,name);
         }
         if(name != "fuLuShou" && name != "nineTower" && name != "nineTower1" && name != "tenYama" && name != "treeKing" && name != "treeKingCommon")
         {
            disableNativeSweep(panel);
         }
         if(name == "forest")
         {
            panel["btn_buy"].visible = true;
         }
         if(name == "nineTower")
         {
            panel["btn2"].visible = typeAvailable(13);
            panel["btn3"].visible = typeAvailable(21);
         }
         if(name == "tenYama")
         {
            second = false;
            for(var key:String in nativeStages)
            {
               if(int(key) >= 401101 && int(key) <= 401501 && !nativeStages[key].stage.locked)
               {
                  second = true;
               }
            }
            panel["btn2"].visible = second;
         }
      }
      
      private static function typeAvailable(type:int) : Boolean
      {
         for each(var row:Object in nativeStages)
         {
            if(int(row.group.id) == 3 && int(row.stage.type) == type && !row.stage.locked)
            {
               return true;
            }
         }
         return false;
      }
      
      private static function disableNativeSweep(panel:DisplayObjectContainer) : void
      {
         var i:int = 0;
         var children:Array = [];
         i = 0;
         while(i < panel.numChildren)
         {
            children.push(panel.getChildAt(i));
            i++;
         }
         for each(var child:DisplayObject in children)
         {
            if(child is SimpleButton && /^s\d+$/.test(child.name))
            {
               nativeDisable(child,"扫荡暂未接入日常挑战。",false);
            }
            else if(child.name == "btnSweep")
            {
               nativeDisable(child,"扫荡暂未接入日常挑战。");
            }
            else if(child is DisplayObjectContainer)
            {
               disableNativeSweep(child as DisplayObjectContainer);
            }
         }
      }
      
      private static function target(id:int) : Boolean
      {
         return id >= 300101 && id <= 300113 || id >= 100011 && id <= 100303 || id >= 400101 && id <= 401501 && id % 100 == 1 || [200101,200201,200301,700101,700102,700201,700202,700301,700302].indexOf(id) >= 0;
      }
      
      private static function battle() : Object
      {
         return cls("com.wdcgame.engine.core.GameFrame").battleModelManager.levelInfo;
      }
      
      public static function redirectReplay(id:int, kind:String) : Boolean
      {
         var current:Object;
         var room:Object;
         var currentRoot:int;
         var gateClass:Class;
         var rid:String;
         var old:Object;
         var p:Object;
         var done:Boolean;
         var serial:int;
         var owner:Object;
         var same:Function;
         var cancel:Function;
         var fail:Function;
         if(!isLocal() || !target(id))
         {
            return false;
         }
         if(replayPending || queuedTransition)
         {
            return true;
         }
         room = cls("com.wdcgame.engine.managers.LevelModelManager").getIns().getLevelByID(id);
         current = battle();
         if(room && int(room.replayBId) > 0 && int(room.replayBId) != id)
         {
            currentRoot = current ? (int(current.Config.replayBId) > 0 ? int(current.Config.replayBId) : int(current.Config.id)) : 0;
            if(!session || currentRoot != int(room.replayBId))
            {
               alert("请从日常挑战重新进入该层");
               return true;
            }
            gateClass = cls("models.vo.GateWayParam") as Class;
            facade().sendNotification("CMD_EXIT_BATTLE_TO_OTHER_BATTLE_SERVER",new gateClass(4,id,null,false));
            return true;
         }
         replayPending = true;
         owner = player();
         rid = String(cls("modules.utils.Unify").rid);
         old = battle();
         p = proxy();
         done = false;
         serial = ++replaySerial;
         same = function():Boolean
         {
            return serial == replaySerial && player() === owner && String(cls("modules.utils.Unify").rid) == rid && battle() === old;
         };
         cancel = function():void
         {
            if(!same())
            {
               return;
            }
            replaySerial += 1;
            replayPending = false;
            pendingId = 0;
            if(kind == "fromSetReplay")
            {
               cls("models.managers.CommandModelManager").resume();
            }
            else
            {
               cls("models.managers.CommandModelManager").exitBattle();
               cls("models.managers.CommandModelManager").gtoToLastTown();
            }
         };
         fail = function(r:Object = null):void
         {
            if(done)
            {
               return;
            }
            done = true;
            cancel();
         };
         p.sendMessage("scene.dailyHandler.getLocalDaily",function(r:Object):void
         {
            var st:Object;
            var found:Object;
            var g:Object;
            var x:Object;
            var cost:int;
            var enter:Function;
            var warning:Object;
            if(done)
            {
               return;
            }
            done = true;
            if(!same())
            {
               return;
            }
            if(!r || r.code != 200)
            {
               cancel();
               return;
            }
            found = null;
            st = null;
            for each(g in r.groups)
            {
               for each(x in g.stages)
               {
                  if(int(x.id) == id)
                  {
                     found = g;
                     st = x;
                  }
               }
            }
            if(!found || st.locked)
            {
               cancel();
               alert(st && st.locked ? String(st.locked) : "请返回日常挑战选择关卡");
               return;
            }
            cost = found.remaining > 0 ? 0 : int(found.cost);
            enter = function():void
            {
               if(!same())
               {
                  return;
               }
               replaySerial += 1;
               replayPending = false;
               pendingId = id;
               pendingCost = cost;
               pendingToken = String(r.token);
               pendingDay = String(r.day);
               var c:Class = cls("models.vo.GateWayParam") as Class;
               facade().sendNotification("CMD_EXIT_BATTLE_TO_OTHER_BATTLE_SERVER",new c(4,id,null,false));
               facade().sendNotification("CLOSE_MODULE");
            };
            if(cost > 0)
            {
               warning = p.againSure(0,"再次挑战消耗 " + cost + " 点券，进入成功时扣除。是否继续？",false,cancel);
               warning.backFunction = enter;
               warning.cancelFunction = cancel;
            }
            else
            {
               enter();
            }
         },{},function(r:Object):void
         {
            if(!r || r.code != 200)
            {
               fail(r);
            }
         },fail);
         return true;
      }
      
      public static function transition(note:Object) : Boolean
      {
         if(!isLocal())
         {
            return false;
         }
         var g:Object = note ? note.getBody() : null;
         var old:Object = battle();
         if(!g || !target(int(g.battleId)) || !old || !target(int(old.Config.id)))
         {
            return false;
         }
         if(queuedTransition)
         {
            return true;
         }
         nextId = int(g.battleId);
         if(old.isSettle)
         {
            return false;
         }
         queuedTransition = {
            "gate":g,
            "level":old,
            "owner":player(),
            "rid":String(cls("modules.utils.Unify").rid)
         };
         cls("models.managers.CommandModelManager").exitBattle(g);
         return true;
      }
      
      public static function afterExit(r:Object, old:Object) : void
      {
         var q:Object;
         if(!isLocal() || !queuedTransition || queuedTransition.level !== old)
         {
            return;
         }
         q = queuedTransition;
         queuedTransition = null;
         if(!r || r.code != 200)
         {
            pendingId = 0;
            return;
         }
         setTimeout(function():void
         {
            if(player() !== q.owner || String(cls("modules.utils.Unify").rid) != q.rid || battle() !== q.level || !q.level.isSettle)
            {
               return;
            }
            facade().sendNotification("CMD_EXIT_BATTLE_TO_OTHER_BATTLE_SERVER",q.gate);
         },0);
      }
      
      public static function decorateRequest(req:Object) : void
      {
         var id:int = 0;
         if(!isLocal() || !req)
         {
            return;
         }
         var route:String = String(req.route);
         var q:Object = req.param;
         if(route.indexOf("entry") >= 0)
         {
            session = "";
            activeId = 0;
            pendingId = 0;
            nextId = 0;
            queuedTransition = null;
            replayPending = false;
            replaySerial += 1;
            detach();
            return;
         }
         if(route == "scene.copyHandler.createSinglePlayerCopy" && q)
         {
            id = int(q.mid);
            if(target(id))
            {
               q.localDailySession = session;
               if(id == pendingId)
               {
                  q.localDailyToken = pendingToken;
                  q.localDailyDay = pendingDay;
                  q.localDailyCost = pendingCost;
               }
               activeId = id;
            }
            else
            {
               activeId = 0;
               session = "";
            }
            pendingId = 0;
            nextId = 0;
         }
         else if((route == "scene.copyHandler.finishSingleCopy" || route == "scene.copyHandler.abandonSingleCopy") && q && session && target(activeId))
         {
            q.localDailySession = session;
            q.localDailyNext = nextId;
         }
      }
      
      public static function acceptCreate(r:Object) : void
      {
         if(!isLocal())
         {
            return;
         }
         if(r && r.code == 200 && r.localDailySession)
         {
            session = String(r.localDailySession);
         }
         else if(r && r.code == 200 && !target(int(r.mid)))
         {
            session = "";
         }
      }
   }
}

