package localfix
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.Point;
   import flash.system.ApplicationDomain;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   
   public final class LocalBoatUI
   {
      
      private static const FILE:String = "assets/module/timeBoat_20180910_1.swf";
      
      private static var host:DisplayObjectContainer;
      
      private static var root:Sprite;
      
      private static var domain:ApplicationDomain;
      
      private static var data:Object;
      
      private static var owner:Object;
      
      private static var rid:String;
      
      private static var navigate:Function;
      
      private static var epoch:int = 0;
      
      private static var page:int = 0;
      
      private static var busy:Boolean = false;
      
      private static var confirming:Boolean = false;
      
      private static var errorMessage:String = "";
      
      private static const GRAY:Array = [0.3,0.59,0.11,0,0,0.3,0.59,0.11,0,0,0.3,0.59,0.11,0,0,0,0,0,1,0];
      
      private static var icons:Array = [];
      
      public function LocalBoatUI()
      {
         super();
      }
      
      private static function cls(name:String) : Object
      {
         return getDefinitionByName(name);
      }
      
      private static function player() : Object
      {
         return cls("modules.utils.Unify").player;
      }
      
      private static function currentRid() : String
      {
         return String(cls("modules.utils.Unify").rid);
      }
      
      private static function proxy() : Object
      {
         var c:Class = cls("models.proxys.RequestProxy") as Class;
         return new c();
      }
      
      private static function facade() : Object
      {
         return cls("com.wdcgame.frame.ApplicationFacade").getInstance();
      }
      
      private static function alert(message:String) : void
      {
         cls("modules.utils.Unify").alert(0,message);
      }
      
      private static function local() : Boolean
      {
         return Boolean(cls("models.GameData").isDevelopLocal);
      }
      
      private static function active(e:int) : Boolean
      {
         return e == epoch && root != null && root.stage != null && player() === owner && currentRid() == rid;
      }
      
      public static function open(h:DisplayObjectContainer, go:Function = null) : void
      {
         if(!local() || !h || !h.stage)
         {
            return;
         }
         detach();
         host = h;
         owner = player();
         rid = currentRid();
         navigate = go;
         page = 0;
         root = new Sprite();
         var p:Point = h.globalToLocal(new Point(h.stage.stageWidth / 2,h.stage.stageHeight / 2));
         root.x = p.x - 470;
         root.y = p.y - 295;
         root.addEventListener("removedFromStage",removed);
         h.addChild(root);
         label(root,280,253,380,32,"正在读取时光之舟…",18,16770468,"center");
         link(root,814,107,70,28,"关闭",detach,16770468);
         loadArt();
         load();
      }
      
      public static function detach() : void
      {
         epoch++;
         var old:Sprite = root;
         root = null;
         if(old)
         {
            old.removeEventListener("removedFromStage",removed);
            stopClips(old);
            if(old.parent)
            {
               old.parent.removeChild(old);
            }
         }
         disposeIcons();
         host = null;
         domain = null;
         data = null;
         owner = null;
         rid = "";
         navigate = null;
         busy = false;
         confirming = false;
         errorMessage = "";
         page = 0;
      }
      
      private static function removed(e:Event) : void
      {
         if(e.target === root)
         {
            detach();
         }
      }
      
      private static function stopClips(d:DisplayObject) : void
      {
         var i:int = 0;
         if(d is MovieClip)
         {
            MovieClip(d).stop();
         }
         var c:DisplayObjectContainer = d as DisplayObjectContainer;
         if(c)
         {
            i = 0;
            while(i < c.numChildren)
            {
               stopClips(c.getChildAt(i));
               i++;
            }
         }
      }
      
      private static function disposeIcons() : void
      {
         for each(var icon:Object in icons)
         {
            icon.dispose();
         }
         icons = [];
      }
      
      private static function loadArt() : void
      {
         var e:int = epoch;
         var url:String = String(cls("com.wdcgame.net.AssetsURL").PATH) + "assets/module/timeBoat_20180910_1.swf";
         var ready:Function = function(asset:Object, remainingQueueLength:int = 0):void
         {
            var d:ApplicationDomain = null;
            if(!active(e))
            {
               return;
            }
            try
            {
               d = asset.loaderInfo.applicationDomain;
               for each(var name:String in ["mainPanel","mainItem","light","timeEnergyPanel","energyItem","timeGiftPanel"])
               {
                  if(!d.hasDefinition(name))
                  {
                     throw new Error(name);
                  }
               }
               domain = d;
               render();
            }
            catch(problem:Error)
            {
               artFailed(e);
            }
         };
         var failed:Function = function(... rest):void
         {
            artFailed(e);
         };
         cls("com.wdcgame.net.AssetManager").getIns().loadAsset(url,"swf",ready,null,0,0,null,failed);
      }
      
      private static function artFailed(e:int) : void
      {
         if(!active(e))
         {
            return;
         }
         while(root.numChildren)
         {
            root.removeChildAt(0);
         }
         label(root,230,253,480,58,"时光之舟资源读取失败，请重新打开。",18,16770468,"center");
         link(root,814,107,70,28,"关闭",detach,16770468);
      }
      
      private static function skin(name:String) : MovieClip
      {
         var c:Class = domain.getDefinition(name) as Class;
         var mc:MovieClip = new c() as MovieClip;
         mc.stop();
         return mc;
      }
      
      private static function label(parent:DisplayObjectContainer, x:Number, y:Number, w:Number, h:Number, value:String, size:int = 14, color:uint = 6436117, align:String = "left", bold:Boolean = false) : TextField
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
         f.defaultTextFormat = new TextFormat("宋体",size,color,bold,null,null,null,null,align);
         f.text = value;
         parent.addChild(f);
         return f;
      }
      
      private static function link(parent:DisplayObjectContainer, x:Number, y:Number, w:Number, h:Number, value:String, callback:Function, color:uint = 7947548) : void
      {
         var f:TextField = label(parent,x,y,w,h,value,14,color,"center");
         f.mouseEnabled = true;
         bind(f,callback,true,true);
      }
      
      private static function bind(target:DisplayObject, callback:Function, enabled:Boolean = true, allowBusy:Boolean = false) : void
      {
         var e:int;
         if(target is SimpleButton)
         {
            SimpleButton(target).enabled = enabled;
         }
         if(target is Sprite)
         {
            Sprite(target).buttonMode = enabled;
         }
         target.filters = enabled ? [] : [new ColorMatrixFilter(GRAY)];
         if(!enabled)
         {
            target.mouseEnabled = false;
            return;
         }
         e = epoch;
         target.addEventListener("click",function(event:MouseEvent):void
         {
            event.stopImmediatePropagation();
            if(active(e) && (allowBusy || !busy && !confirming))
            {
               callback();
            }
         });
      }
      
      private static function addIcon(parent:DisplayObjectContainer, name:String, x:Number, y:Number) : void
      {
         var c:Class = cls("modules.utils.IconLoad") as Class;
         var icon:Object = new c();
         icon.x = x;
         icon.y = y;
         parent.addChild(icon as DisplayObject);
         icons.push(icon);
         icon.load(icon.getIconUrlByType("timeEnergy",name));
      }
      
      private static function render() : void
      {
         if(!active(epoch) || !domain)
         {
            return;
         }
         disposeIcons();
         while(root.numChildren)
         {
            stopClips(root.getChildAt(0));
            root.removeChildAt(0);
         }
         var ship:MovieClip = skin("mainPanel");
         root.addChild(ship);
         bind(ship["btn_close"],detach,true,true);
         homeItems();
         if(page == 1)
         {
            energyPanel();
         }
         else if(page == 2)
         {
            giftPanel();
         }
      }
      
      private static function homeItems() : void
      {
         var i:int = 0;
         var slot:MovieClip = null;
         var entries:Array = [{
            "icon":"10130.png",
            "page":1
         },{
            "icon":"10135.png",
            "page":0
         },{
            "icon":"10182.png",
            "page":2
         }];
         for(i = 0; i < 8; )
         {
            slot = skin("mainItem");
            slot.x = 230 + i % 4 * (slot.width + 20);
            slot.y = 232 + int(i / 4) * (slot.height + 9);
            root.addChild(slot);
            slot["mcName"].gotoAndStop(1);
            slot.mouseChildren = false;
            if(i < entries.length)
            {
               configuredEntry(slot,entries[i]);
            }
            else
            {
               slot.mouseEnabled = false;
            }
            i++;
         }
         var status:String = errorMessage ? errorMessage : (busy ? "正在读取本档次数与进度…" : (data && data.boatLocked ? String(data.boatLocked) : "时光商店暂无开放商品，暂不可用。"));
         label(root,230,535,500,34,status,14,6632725,"center");
         if(errorMessage)
         {
            link(root,668,535,62,28,"刷新",load);
         }
      }
      
      private static function configuredEntry(slot:MovieClip, entry:Object) : void
      {
         var glow:MovieClip;
         var enabled:Boolean;
         slot["mcName"].visible = false;
         addIcon(slot,String(entry.icon),13,12);
         glow = skin("light");
         glow.x = 13;
         glow.y = 12;
         glow.visible = false;
         glow.mouseEnabled = false;
         glow.mouseChildren = false;
         slot.addChild(glow);
         enabled = int(entry.page) > 0 && data != null && !data.boatLocked && !busy && !confirming;
         bind(slot,function():void
         {
            page = int(entry.page);
            errorMessage = "";
            render();
         },enabled);
         if(enabled)
         {
            slot.addEventListener("mouseOver",function(e:MouseEvent):void
            {
               glow.visible = true;
               glow.gotoAndPlay(1);
            });
            slot.addEventListener("mouseOut",function(e:MouseEvent):void
            {
               glow.visible = false;
               glow.stop();
            });
         }
      }
      
      private static function closePage() : void
      {
         page = 0;
         render();
      }
      
      private static function panelStatus(parent:DisplayObjectContainer, x:Number, y:Number, w:Number) : Boolean
      {
         if(data)
         {
            return true;
         }
         label(parent,x,y,w,66,errorMessage ? errorMessage : "正在读取本档次数与进度…",16,7947548,"center");
         if(!busy)
         {
            link(parent,x + w / 2 - 45,y + 66,90,28,"刷新",load);
         }
         return false;
      }
      
      private static function energyPanel() : void
      {
         var progress:MovieClip;
         var cap:int;
         var energy:int;
         var groups:Array;
         var g:Object;
         var message:String;
         var status:TextField;
         var i:int;
         var panel:MovieClip = skin("timeEnergyPanel");
         root.addChild(panel);
         bind(panel["btn_close"],closePage,true,true);
         bind(panel["btn_add"],function():void
         {
         },false);
         progress = panel["mcProgress"] as MovieClip;
         cap = int(cls("models.configs.CommonConfig").timeEnergyMax);
         energy = int(data ? int(data.energy) : 0);
         progress.gotoAndStop(Math.min(progress.totalFrames,Math.max(1,Math.round((progress.totalFrames - 1) * Math.max(0,Math.min(1,cap > 0 ? energy / cap : 0))) + 1)));
         label(panel,300,83,150,24,"时光能量",18);
         label(panel,330,108,84,24,energy + " / " + cap,14,6304269,"center");
         label(panel,526,83,200,64,"时光能量可兑换挑战次数\n速通能量：" + (data ? data.sweepEnergy : 0) + "\n道具补充暂未接入",12);
         if(!panelStatus(panel,205,211,530))
         {
            return;
         }
         groups = [];
         for each(g in data.groups)
         {
            if(g.exchangeSupported && [3,25,5,7].indexOf(int(g.id)) >= 0)
            {
               groups.push(g);
            }
         }
         groups.sort(function(a:Object, b:Object):Number
         {
            return order(int(a.id)) - order(int(b.id));
         });
         message = data.boatLocked ? String(data.boatLocked) : "每次兑换恢复 1 次已消耗的免费挑战；每周额度见各项。";
         if(errorMessage)
         {
            message = errorMessage;
         }
         status = label(panel,190,453,550,45,message,14,7947548);
         i = 0;
         while(i < groups.length)
         {
            energyRow(panel,groups[i],154 + i * 71,status,message);
            i = i + 1;
         }
         link(panel,665,505,78,27,busy ? "读取中…" : "刷新",load);
      }
      
      private static function order(id:int) : int
      {
         return id == 3 ? 3 : (id == 25 ? 4 : (id == 5 ? 6 : (id == 7 ? 8 : 100)));
      }
      
      private static function energyRow(panel:MovieClip, g:Object, y:Number, status:TextField, message:String) : void
      {
         var id:int;
         var reason:String;
         var canGo:Boolean;
         var stage:Object;
         var row:MovieClip = skin("energyItem");
         row.x = 185;
         row.y = y;
         panel.addChild(row);
         id = int(g.id);
         addIcon(row,id == 25 ? "2.png" : id + ".png",8,2);
         reason = data.boatLocked ? String(data.boatLocked) : (g.exchangeLocked ? String(g.exchangeLocked) : (int(g.remaining) >= int(g.freeLimit) ? "免费次数已满" : (int(g.weekRemaining) <= 0 ? "本周兑换次数已用完" : (int(data.energy) < int(g.exchangeCost) ? "时光能量不足" : ""))));
         if(reason)
         {
            row.addEventListener("rollOver",function(e:MouseEvent):void
            {
               status.text = g.name + "：" + reason;
            });
            row.addEventListener("rollOut",function(e:MouseEvent):void
            {
               status.text = message;
            });
         }
         label(row,334,42,115,21,"剩余次数：" + g.weekRemaining,13);
         label(row,447,42,124,21,"挑战次数：" + g.remaining + "/" + g.freeLimit,13);
         bind(row["btnBuy"],function():void
         {
            exchange(id);
         },!reason && !busy && !confirming);
         canGo = false;
         for each(stage in g.stages)
         {
            if(!stage.locked)
            {
               canGo = true;
            }
         }
         bind(row["btnGo"],function():void
         {
            goToGroup(id);
         },canGo && !busy && !confirming);
      }
      
      private static function goToGroup(id:int) : void
      {
         if(!active(epoch))
         {
            return;
         }
         var callback:Function = navigate;
         var h:DisplayObjectContainer = host;
         var module:String = id == 3 ? "nineTower" : (id == 25 ? "forest" : (id == 5 ? "tenYama" : "treeKing"));
         detach();
         if(callback != null)
         {
            callback(h,id);
         }
         else
         {
            proxy().openModule(module);
         }
      }
      
      private static function giftPanel() : void
      {
         var intro:String;
         var panel:MovieClip = skin("timeGiftPanel");
         root.addChild(panel);
         bind(panel["btn_close"],closePage,true,true);
         if(!panelStatus(panel,265,165,413))
         {
            bind(panel["item1"]["btn"],function():void
            {
            },false);
            bind(panel["item2"]["btn"],function():void
            {
            },false);
            return;
         }
         intro = data.boatLocked ? String(data.boatLocked) : (int(data.offlineDays) > 0 ? "欢迎归来！时光之舟为你寻回 " + data.offlineDays + " 天的部分奖励：" : "暂无可寻回的离线礼包。\n累计完整未登录日后可在此寻回。");
         label(panel,265,165,413,54,intro,18);
         giftColumn(panel["item1"],false);
         giftColumn(panel["item2"],true);
         label(panel,275,462,384,26,"仅可选择其中 1 种寻回方式（最多累计 5 天）",13,7947548,"center");
      }
      
      private static function giftColumn(item:MovieClip, twice:Boolean) : void
      {
         var gift:Array;
         var values:String;
         label(item,20,0,160,26,twice ? "双倍寻回" : "普通寻回",18,0,"center");
         gift = (twice ? data.doubleGift : data.normalGift) as Array;
         values = "经验：" + amount(gift,"exp") + "\n灵魂：" + amount(gift,"spirit") + "\n时光能量 +" + amount(gift,"energy") + "\n速通能量 +" + amount(gift,"sweepEnergy");
         label(item,11,35,184,113,values,18,15553536);
         label(item,12,163,182,26,twice ? "寻回消耗：" + data.doubleCost + "点券" : "寻回消耗：免费",18,6233605);
         bind(item["btn"],function():void
         {
            claim(twice ? 1 : 0);
         },!data.boatLocked && int(data.offlineDays) > 0 && !busy && !confirming);
      }
      
      private static function amount(items:Array, kind:String) : int
      {
         if(items)
         {
            for each(var item:Object in items)
            {
               if(String(item.subType) == kind)
               {
                  return int(item.count);
               }
            }
         }
         return 0;
      }
      
      private static function exchange(id:int) : void
      {
         if(!data)
         {
            return;
         }
         request("scene.dailyHandler.exchangeLocalCount",{
            "id":id,
            "token":data.token,
            "day":data.day
         },true);
      }
      
      private static function claim(twice:int) : void
      {
         var expectedOwner:Object;
         var expectedRid:String;
         var e:int;
         var day:String;
         var cost:int;
         var token:String;
         var run:Function;
         var cancel:Function;
         var warning:Object;
         if(!data || busy || confirming)
         {
            return;
         }
         e = epoch;
         expectedOwner = owner;
         expectedRid = rid;
         token = String(data.token);
         day = String(data.day);
         cost = int(data.doubleCost);
         run = function():void
         {
            if(!active(e) || player() !== expectedOwner || currentRid() != expectedRid || !data || String(data.token) != token || String(data.day) != day)
            {
               return;
            }
            confirming = false;
            request("scene.dailyHandler.claimLocalTimeGift",{
               "double":twice,
               "token":token,
               "day":day
            },true);
         };
         if(!twice)
         {
            run();
            return;
         }
         confirming = true;
         render();
         cancel = function():void
         {
            if(active(e))
            {
               confirming = false;
               render();
            }
         };
         warning = proxy().againSure(0,"消耗 " + cost + " 点券领取双倍离线礼包？",false,cancel);
         warning.backFunction = run;
         warning.cancelFunction = cancel;
      }
      
      private static function load() : void
      {
         request("scene.dailyHandler.getLocalDaily",{},false);
      }
      
      private static function request(route:String, q:Object, grant:Boolean) : void
      {
         var expectedOwner:Object;
         var expectedRid:String;
         var p:Object;
         var delivered:Boolean;
         var e:int;
         var same:Function;
         var fail:Function;
         if(!active(epoch) || busy || confirming)
         {
            return;
         }
         busy = true;
         errorMessage = "";
         render();
         e = epoch;
         expectedOwner = owner;
         expectedRid = rid;
         p = proxy();
         delivered = false;
         same = function():Boolean
         {
            return player() === expectedOwner && currentRid() == expectedRid;
         };
         fail = function(r:Object = null):void
         {
            if(delivered || !same())
            {
               return;
            }
            delivered = true;
            if(!active(e))
            {
               return;
            }
            busy = false;
            data = null;
            errorMessage = r && r.msg ? String(r.msg) : "读取失败，请重新打开或刷新。";
            render();
         };
         p.sendMessage(route,function(r:Object):void
         {
            if(delivered || !same())
            {
               return;
            }
            delivered = true;
            if(grant && r && int(r.code) == 200)
            {
               p.updateSaveData(r);
            }
            if((grant || active(e)) && r && int(r.code) == 200)
            {
               expectedOwner.energy = r.energy;
               expectedOwner.sweepEnergy = r.sweepEnergy;
               facade().sendNotification("UPDATE_MONEY");
            }
            if(!active(e))
            {
               return;
            }
            busy = false;
            if(!r || int(r.code) != 200 || !(r.groups is Array))
            {
               data = null;
               errorMessage = r && r.msg ? String(r.msg) : "读取失败，请刷新后重试。";
               render();
               return;
            }
            data = r;
            if(grant && route == "scene.dailyHandler.claimLocalTimeGift")
            {
               page = 0;
            }
            render();
         },q,function(r:Object):void
         {
            if(!r || int(r.code) != 200)
            {
               fail(r);
            }
         },fail);
      }
   }
}

