package localfix
{
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   
   public final class LocalGrowthUI
   {
      
      private static var host:DisplayObjectContainer;
      
      private static var panel:Sprite;
      
      private static var nativePanel:MovieClip;
      
      private static var data:Object;
      
      private static var tab:int = 0;
      
      private static var epoch:int = 0;
      
      private static var busy:Boolean = false;
      
      private static var role:String = "p1";
      
      private static var tooltip:Object;
      
      private static var collecting:Boolean = false;
      
      private static var nativeObjects:Array = [];
      
      private static var collectTaskIds:Array = [];
      
      private static var collectRewardIds:Array = [];
      
      public function LocalGrowthUI()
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
      
      private static function facade() : Object
      {
         return cls("com.wdcgame.frame.ApplicationFacade").getInstance();
      }
      
      private static function proxy() : Object
      {
         var c:Class = cls("models.proxys.RequestProxy") as Class;
         return new c();
      }
      
      private static function player() : Object
      {
         return cls("models.managers.UserModelManager").getIns().getCurretPlayerInfo();
      }
      
      private static function alert(t:String) : void
      {
         var factory:Object = cls("modules.utils.CreateComponent");
         var layer:DisplayObjectContainer = factory.moduleTopLayer as DisplayObjectContainer;
         var previousCount:int = layer.numChildren;
         factory.createAutoWarnBar(t);
         if(layer.numChildren != previousCount + 1)
         {
            return;
         }
         var bar:DisplayObjectContainer = layer.getChildAt(previousCount) as DisplayObjectContainer;
         if(!bar || !bar.stage || bar.numChildren != 2)
         {
            return;
         }
         var field:TextField = bar.getChildAt(1) as TextField;
         if(!field)
         {
            return;
         }
         var background:Object = bar.getChildAt(0);
         var html:String = field.htmlText;
         var textWidth:Number = Math.min(Math.ceil(field.width),Math.max(40,Math.min(520,bar.stage.stageWidth - 104)));
         field.autoSize = "left";
         field.multiline = true;
         field.wordWrap = true;
         field.width = textWidth;
         field.htmlText = html;
         background.width = field.width + 80;
         background.height = Math.max(55,Math.ceil(field.height) + 30);
         background.x = Math.floor((bar.stage.stageWidth - background.width) / 2);
         background.y = Math.floor((bar.stage.stageHeight - background.height) / 2);
         field.x = background.x + (background.width - field.width) / 2;
         field.y = background.y + (background.height - field.height) / 2;
      }
      
      private static function hideTip() : void
      {
         if(tooltip)
         {
            tooltip.removeFromParent(true);
            tooltip = null;
         }
      }
      
      private static function clearNative() : void
      {
         var i:int = 0;
         var o:Object = null;
         hideTip();
         for(i = 0; i < nativeObjects.length; )
         {
            o = nativeObjects[i];
            o.dispose();
            if(o.parent)
            {
               o.parent.removeChild(o as DisplayObject);
            }
            i++;
         }
         nativeObjects = [];
         nativePanel = null;
         if(panel)
         {
            while(panel.numChildren)
            {
               panel.removeChildAt(0);
            }
         }
      }
      
      public static function detach() : void
      {
         epoch++;
         busy = false;
         collecting = false;
         collectTaskIds = [];
         collectRewardIds = [];
         data = null;
         clearNative();
         if(panel && panel.parent)
         {
            panel.parent.removeChild(panel);
         }
         panel = null;
         host = null;
      }
      
      public static function open(h:Object, index:int) : Boolean
      {
         if(!isLocal())
         {
            return false;
         }
         facade().sendNotification("CLOSE_VIEW");
         detach();
         if(index != 0)
         {
            return false;
         }
         host = h as DisplayObjectContainer;
         tab = index;
         panel = new Sprite();
         host.addChild(panel);
         load();
         return true;
      }
      
      private static function movie(n:String) : MovieClip
      {
         return Object(host).getMovieClip(n) as MovieClip;
      }
      
      private static function stamp(parent:DisplayObjectContainer, x:Number, y:Number) : void
      {
         var b:Bitmap = Object(host).getBitmap("getIcon") as Bitmap;
         b.x = x;
         b.y = y;
         parent.addChild(b);
      }
      
      private static function gray(d:DisplayObject, v:Boolean) : void
      {
         cls("modules.utils.Unify").imageIsGray(d,v);
      }
      
      private static function text(parent:DisplayObjectContainer, x:Number, y:Number, w:Number, h:Number, t:String, size:int = 16, color:uint = 6233605, bold:Boolean = false, align:String = "left") : TextField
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
         f.text = t;
         parent.addChild(f);
         return f;
      }
      
      private static function link(x:Number, y:Number, w:Number, t:String, cb:Function, enabled:Boolean = true) : void
      {
         var f:TextField;
         var tf:TextFormat;
         var b:Sprite = new Sprite();
         b.x = x;
         b.y = y;
         b.buttonMode = enabled;
         b.mouseChildren = false;
         f = text(b,0,0,w,25,t,14,enabled ? 6233605 : 10187604,false,"center");
         tf = f.defaultTextFormat;
         tf.underline = true;
         f.setTextFormat(tf);
         panel.addChild(b);
         if(enabled)
         {
            b.addEventListener("click",function(e:MouseEvent):void
            {
               if(!busy)
               {
                  cb();
               }
            });
         }
      }
      
      private static function escape(t:String) : String
      {
         return t.split("&").join("&amp;").split("<").join("&lt;").split(">").join("&gt;").split("\n").join("<br/>");
      }
      
      private static function tipPosition() : void
      {
         if(!tooltip || !panel)
         {
            return;
         }
         tooltip.x = panel.mouseX + 15;
         tooltip.y = panel.mouseY + 15;
         if(tooltip.x + tooltip.width > 930)
         {
            tooltip.x = panel.mouseX - tooltip.width - 5;
         }
         if(tooltip.y + tooltip.height > 580)
         {
            tooltip.y = panel.mouseY - tooltip.height;
         }
         tooltip.x = Math.max(5,tooltip.x);
         tooltip.y = Math.max(5,tooltip.y);
      }
      
      private static function bindTip(d:DisplayObject, t:String) : void
      {
         d.addEventListener("rollOver",function(e:MouseEvent):void
         {
            if(!panel || !d.stage)
            {
               return;
            }
            hideTip();
            tooltip = cls("org.moon.TipsManager").getIns().getshowSimple(escape(t));
            panel.addChild(tooltip as DisplayObject);
            tipPosition();
         });
         d.addEventListener("mouseMove",function(e:MouseEvent):void
         {
            tipPosition();
         });
         d.addEventListener("rollOut",function(e:MouseEvent):void
         {
            hideTip();
         });
      }
      
      private static function base() : void
      {
         var i:int = 0;
         var chest:MovieClip = null;
         clearNative();
         if(tab == 0)
         {
            nativePanel = movie("activePanel");
            panel.addChild(nativePanel);
            MovieClip(nativePanel["progress"]).gotoAndStop(1);
            for(i = 1; i <= 5; )
            {
               chest = nativePanel["btnGet" + i];
               chest.gotoAndStop(3);
               chest.mouseEnabled = false;
               chest.mouseChildren = false;
               i++;
            }
            nativePanel["btnGet11"].visible = false;
            nativePanel["btnGet12"].visible = false;
            nativePanel["btnGetAll"].visible = false;
         }
      }
      
      private static function request(route:String, q:Object, grant:Boolean) : void
      {
         var p:Object;
         var owner:Object;
         var rid:String;
         var delivered:Boolean;
         var e:int;
         var sameSave:Function;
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
         sameSave = function():Boolean
         {
            return player() === owner && String(cls("modules.utils.Unify").rid) == rid;
         };
         fail = function(r:Object = null):void
         {
            if(e != epoch || !sameSave())
            {
               return;
            }
            busy = false;
            collecting = false;
            collectTaskIds = [];
            collectRewardIds = [];
            if(panel)
            {
               if(data)
               {
                  render();
               }
               else
               {
                  base();
                  text(panel,320,245,460,60,"活跃资料读取失败，请重试。",17);
                  link(475,320,150,"重新读取",load);
               }
            }
         };
         p.sendMessage(route,function(r:Object):void
         {
            if(!sameSave() || delivered)
            {
               return;
            }
            delivered = true;
            if(grant && r && r.code == 200 && r.give && r.give.length)
            {
               p.updateSaveData(r);
            }
            if(e != epoch)
            {
               return;
            }
            busy = false;
            if(!r || r.code != 200 || !r.tasks || !r.rewards)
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
            text(panel,320,260,460,40,"正在读取本档活跃记录…",17);
         }
         request("scene.livenessHandler.getLocalGrowth",{},false);
      }
      
      private static function claim(id:int, reward:Boolean) : void
      {
         if(!data || busy)
         {
            return;
         }
         request(reward ? "scene.livenessHandler.claimLocalReward" : "scene.livenessHandler.claimLocalTask",{
            "id":id,
            "day":data.day,
            "token":data.token
         },reward);
      }
      
      private static function help() : void
      {
         var notes:Array = data && data.notes ? data.notes : [];
         alert("成长之路 · 本地基础版\n\n" + notes.join("\n") + "\n北京时间每日0点、周一0点重置；仅本周期可领取。\n日常任务原等级和前置条件保留，未达门槛的任务不显示。\n1000点券任务累计本日消费，先领取100点券任务后显示。\n变强页使用原版培养评分与当前角色战力。");
      }
      
      private static function sideLinks() : void
      {
         link(142,480,60,"刷新",load,!busy);
         link(207,480,65,"规则说明",help,!busy);
         if(collecting)
         {
            text(panel,133,447,143,24,"正在依次领取…",13,9257493,false,"center");
         }
      }
      
      private static function taskConfig(id:int) : Object
      {
         return cls("models.vo.module.ItemVoManager").getIns().getConfigVoById(id,"Liveness");
      }
      
      private static function orderedTasks() : Array
      {
         var rows:Array = data.tasks.concat();
         rows.sort(function(a:Object, b:Object):Number
         {
            var sa:int = a.claimed ? 2 : (a.ready ? 0 : 1);
            var sb:int = b.claimed ? 2 : (b.ready ? 0 : 1);
            if(sa != sb)
            {
               return sa - sb;
            }
            var av:Object = taskConfig(int(a.id));
            var bv:Object = taskConfig(int(b.id));
            return av && bv ? Number(av.order) - Number(bv.order) : int(a.id) - int(b.id);
         });
         return rows;
      }
      
      private static function render() : void
      {
         var progress:MovieClip;
         var list:Sprite;
         var rows:Array;
         var i:int;
         var scroll:Object;
         var r:Object;
         var all:SimpleButton;
         if(!panel || !data)
         {
            return;
         }
         base();
         text(panel,319.75,109.9,52.65,32.1,String(data.dayPoint),24,16776960,false,"center");
         text(panel,310,488,91,23,String(data.weekPoint),16,6233605,false,"center");
         progress = nativePanel["progress"];
         progress.gotoAndStop(Math.max(1,int(Math.min(1,Math.max(0,Number(data.dayPoint) / 150)) * progress.totalFrames)));
         rows = orderedTasks();
         list = new Sprite();
         list.graphics.beginFill(0,0);
         list.graphics.drawRect(0,0,491,267);
         list.graphics.endFill();
         i = 0;
         while(i < rows.length)
         {
            taskRow(list,rows[i],i * 73);
            i = i + 1;
         }
         if(!rows.length)
         {
            text(list,18,96,455,50,"当前等级暂无已开放任务",16,6233605,false,"center");
         }
         scroll = cls("modules.utils.CreateComponent").createScroll(list,792,183,491,267);
         scroll.offset = 14;
         nativeObjects.push(scroll);
         panel.addChild(scroll as DisplayObject);
         for each(r in data.rewards)
         {
            if(r.period == "day")
            {
               dailyReward(r);
            }
            else if(int(r.id) == 11 || int(r.id) == 12)
            {
               weeklyReward(r);
            }
         }
         all = nativePanel["btnGetAll"];
         all.visible = true;
         gray(all,!canCollect() || busy);
         all.useHandCursor = canCollect() && !busy;
         bindTip(all,"依次领取已完成任务积分和已达成、已接入的奖励。\n暂不可用奖励不会领取；每一步使用服务端返回的新凭据。");
         all.addEventListener("click",function(e:MouseEvent):void
         {
            collectAll();
         });
         sideLinks();
         if(collecting)
         {
            collectNext();
         }
      }
      
      private static function taskRow(list:Sprite, t:Object, y:int) : void
      {
         var go:SimpleButton;
         var get:SimpleButton;
         var iconClass:Class;
         var icon:Object;
         var vo:Object;
         var describe:String;
         var explanation:String;
         var row:MovieClip = movie("itemPanel");
         row.y = y;
         list.addChild(row);
         get = row["btn_get"];
         go = row["btn_go"];
         get.y = go.y;
         get.visible = false;
         go.visible = false;
         vo = taskConfig(int(t.id));
         iconClass = cls("modules.utils.IconLoad") as Class;
         icon = new iconClass();
         icon.x = 6;
         icon.y = 6;
         row.addChild(icon as DisplayObject);
         nativeObjects.push(icon);
         if(vo && vo.iconId)
         {
            icon.load(icon.getIconUrl("growth/active/" + vo.iconId));
         }
         describe = vo && vo.describe ? String(vo.describe) : String(t.name);
         text(row,79,9,306,25,describe,16);
         text(row,79,34,306,24,t.claimed ? "完成" : "进度：" + t.progress + "/" + t.target + "    活跃度+" + t.activePoint,16,t.claimed || t.ready ? 30464 : 6233605);
         if(t.claimed)
         {
            stamp(row,get.x + 11,get.y);
         }
         else if(t.ready)
         {
            get.visible = true;
            gray(get,busy);
            get.addEventListener("click",function(e:MouseEvent):void
            {
               claim(int(t.id),false);
            });
         }
         else if(t.openModule && t.openModule != "-1")
         {
            go.visible = true;
            gray(go,busy);
            go.addEventListener("click",function(e:MouseEvent):void
            {
               if(busy)
               {
                  return;
               }
               var p:Object = proxy();
               p.openModule(t.openModule,cls("modules.utils.Unify").getJsonByString(t.openModuleParam),true);
            });
         }
         else
         {
            get.visible = true;
            gray(get,true);
            get.mouseEnabled = false;
         }
         explanation = t.kind == "login" ? "成功登录后记录；跨日请重新进入存档" : (t.kind == "ticket" ? "累计本日有效消费点券" : (t.kind == "spirit" ? "累计本日有效消费灵魂" : "仅统计已有单人挑战成功结算"));
         bindTip(row,describe + "\n" + explanation + "\n" + (t.claimed ? "今日积分已领取" : (t.ready ? "任务已完成，可领取积分" : "进度 " + t.progress + " / " + t.target)));
      }
      
      private static function rewardDetail(r:Object) : String
      {
         var names:Array = [];
         for each(var v:Object in r.items)
         {
            names.push(v.name + " ×" + v.count);
         }
         var state:String = r.claimed ? "本周期已领取" : (!r.enabled ? "暂不可用：" + r.reason : (r.ready ? "可领取" : "活跃度尚未达成"));
         return (r.period == "day" ? "每日" : "每周") + r.point + "分奖励\n" + names.join("、") + "\n" + state;
      }
      
      private static function dailyReward(r:Object) : void
      {
         var b:MovieClip;
         var id:int = int(r.id);
         if(id < 1 || id > 5)
         {
            return;
         }
         b = nativePanel["btnGet" + id];
         b.mouseChildren = false;
         b.mouseEnabled = true;
         b.buttonMode = r.enabled && r.ready && !r.claimed && !busy;
         b.gotoAndStop(b.buttonMode ? 1 : 3);
         gray(b,!r.enabled);
         text(panel,454 + (id - 1) * 75,140,40,23,String(r.point),16,0,false,"center");
         if(r.claimed)
         {
            stamp(nativePanel,b.x - 10,b.y);
         }
         bindTip(b,rewardDetail(r));
         if(b.buttonMode)
         {
            b.addEventListener("rollOver",function(e:MouseEvent):void
            {
               if(!busy)
               {
                  b.gotoAndStop(2);
               }
            });
            b.addEventListener("rollOut",function(e:MouseEvent):void
            {
               b.gotoAndStop(1);
            });
            b.addEventListener("mouseDown",function(e:MouseEvent):void
            {
               if(!busy)
               {
                  b.gotoAndStop(3);
               }
            });
            b.addEventListener("mouseUp",function(e:MouseEvent):void
            {
               if(!busy)
               {
                  b.gotoAndStop(2);
               }
            });
         }
         b.addEventListener("click",function(e:MouseEvent):void
         {
            rewardClick(id);
         });
      }
      
      private static function weeklyReward(r:Object) : void
      {
         var bodyClass:Class;
         var bgClass:Class;
         var body:Object;
         var item:Object;
         var itemClass:Class;
         var n:int = int(r.id) - 11;
         var b:SimpleButton = nativePanel["btnGet" + r.id];
         b.visible = true;
         gray(b,!r.enabled || !r.ready || r.claimed || busy);
         b.useHandCursor = r.enabled && r.ready && !r.claimed && !busy;
         text(panel,479 + n * 141,462.65,100,22.75,r.point + "可领取",14);
         if(r.claimed)
         {
            b.visible = false;
            stamp(nativePanel,b.x,b.y);
         }
         b.addEventListener("click",function(e:MouseEvent):void
         {
            rewardClick(int(r.id));
         });
         bindTip(b,rewardDetail(r));
         bodyClass = cls("modules.utils.prop.PropBody") as Class;
         bgClass = cls("modules.utils.MaterialManager").getIns().getClass("min_body") as Class;
         body = new bodyClass(new bgClass());
         body.x = 412 + n * 142;
         body.y = 460;
         panel.addChild(body as DisplayObject);
         nativeObjects.push(body);
         if(r.items && r.items.length)
         {
            itemClass = cls("models.vo.players.ItemVo") as Class;
            item = new itemClass();
            item.setItemIdNum(int(r.items[0].id),int(r.items[0].count));
            body.addPropByItemVo(item);
         }
         gray(body as DisplayObject,!r.enabled);
         bindTip(body as DisplayObject,rewardDetail(r));
      }
      
      private static function rewardClick(id:int) : void
      {
         var r:Object;
         var names:Array;
         var v:Object;
         var e:int;
         var snapshot:Object;
         var owner:Object;
         var rid:String;
         var p:Object;
         if(!data || busy)
         {
            return;
         }
         r = findReward(id);
         if(!r)
         {
            return;
         }
         if(!r.enabled || r.claimed || !r.ready)
         {
            alert(rewardDetail(r));
            return;
         }
         names = [];
         for each(v in r.items)
         {
            names.push(v.name + " ×" + v.count);
         }
         p = proxy();
         e = epoch;
         snapshot = data;
         owner = player();
         rid = String(cls("modules.utils.Unify").rid);
         p.againSure(0,"领取奖励：" + names.join("、") + "？\n本档本周期仅可领取一次。",false).backFunction = function():void
         {
            if(e == epoch && data === snapshot && player() === owner && String(cls("modules.utils.Unify").rid) == rid)
            {
               claim(id,true);
            }
         };
      }
      
      private static function canCollect() : Boolean
      {
         for each(var t:Object in data.tasks)
         {
            if(t.ready && !t.claimed)
            {
               return true;
            }
         }
         for each(var r:Object in data.rewards)
         {
            if(r.enabled && r.ready && !r.claimed)
            {
               return true;
            }
         }
         return false;
      }
      
      private static function collectAll() : void
      {
         var count:int;
         var names:Array;
         var taskIds:Array;
         var rewardIds:Array;
         var points:int;
         var t:Object;
         var r:Object;
         var available:int;
         var v:Object;
         var e:int;
         var snapshot:Object;
         var owner:Object;
         var rid:String;
         var p:Object;
         var summary:String;
         if(busy || !data || collecting)
         {
            return;
         }
         if(!canCollect())
         {
            alert("当前没有可领取的任务积分或已接入奖励。");
            return;
         }
         points = 0;
         count = 0;
         names = [];
         taskIds = [];
         rewardIds = [];
         for each(t in data.tasks)
         {
            if(t.ready && !t.claimed)
            {
               points += int(t.activePoint);
               count = count + 1;
               taskIds.push(int(t.id));
            }
         }
         for each(r in data.rewards)
         {
            available = (int(r.period == "day" ? data.dayPoint : data.weekPoint)) + points;
            if(r.enabled && !r.claimed && available >= int(r.point))
            {
               rewardIds.push(int(r.id));
               for each(v in r.items)
               {
                  names.push(v.name + " ×" + v.count);
               }
            }
         }
         p = proxy();
         e = epoch;
         snapshot = data;
         owner = player();
         rid = String(cls("modules.utils.Unify").rid);
         summary = (count ? count + "项已完成任务积分" : "") + (names.length ? (count ? "及奖励：" : "奖励：") + names.join("、") : "");
         p.againSure(0,"依次领取" + summary + "？\n暂不可用奖励不领取；关闭页面或失败即停止。",false).backFunction = function():void
         {
            if(e == epoch && data === snapshot && player() === owner && String(cls("modules.utils.Unify").rid) == rid && !busy)
            {
               collectTaskIds = taskIds;
               collectRewardIds = rewardIds;
               collecting = true;
               collectNext();
            }
         };
      }
      
      private static function collectNext() : void
      {
         var t:Object = null;
         var r:Object = null;
         var id:int = 0;
         if(!collecting || busy || !panel || !data)
         {
            return;
         }
         while(collectTaskIds.length)
         {
            id = collectTaskIds.shift();
            t = findTask(id);
            if(t && t.ready && !t.claimed)
            {
               claim(id,false);
               return;
            }
         }
         while(collectRewardIds.length)
         {
            id = collectRewardIds.shift();
            r = findReward(id);
            if(r && r.enabled && r.ready && !r.claimed)
            {
               claim(id,true);
               return;
            }
         }
         collecting = false;
         render();
      }
      
      private static function findTask(id:int) : Object
      {
         for each(var t:Object in data.tasks)
         {
            if(int(t.id) == id)
            {
               return t;
            }
         }
         return null;
      }
      
      private static function findReward(id:int) : Object
      {
         for each(var r:Object in data.rewards)
         {
            if(int(r.id) == id)
            {
               return r;
            }
         }
         return null;
      }
   }
}

