package localfix
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   
   public final class LocalActivityUI
   {
      
      private static var state:Object;
      
      private static var pendingId:int = 0;
      
      private static var pendingCost:int = 0;
      
      private static var session:String = "";
      
      private static var sessionMid:int = 0;
      
      private static var starting:Boolean = false;
      
      private static var nav:Sprite;
      
      public function LocalActivityUI()
      {
         super();
      }
      
      private static function cls(n:String) : Object
      {
         return getDefinitionByName(n);
      }
      
      private static function proxy() : Object
      {
         var c:Class = getDefinitionByName("models.proxys.RequestProxy") as Class;
         return new c();
      }
      
      private static function alert(s:String) : void
      {
         cls("modules.utils.Unify").alert(0,s);
      }
      
      public static function group(id:int) : int
      {
         return id == 500120 || id == 500127 ? 20 : (id == 500106 || id == 500133 ? 24 : 0);
      }
      
      private static function validGroup(s:Object, g:int) : Object
      {
         if(!s || s.clockRollback || !s.groups)
         {
            return null;
         }
         var r:Object = s.groups[String(g)];
         if(!r || Number(r.freeLimit) != 2 || Number(r.paidCost) != 200 || isNaN(Number(r.freeRemain)))
         {
            return null;
         }
         if(Number(r.freeRemain) < 0 || Number(r.freeRemain) > 2)
         {
            return null;
         }
         return r;
      }
      
      private static function refresh(done:Function) : void
      {
         var p:Object = proxy();
         p.sendMessage("scene.activityHandler.getLocalActivityChallenge",function(r:Object):void
         {
            if(!r || r.code != 200)
            {
               done(null);
               return;
            }
            state = r.localActivityChallenge;
            done(state);
         },{},function(r:Object):void
         {
            if(!r || r.code != 200)
            {
               state = null;
               done(null);
            }
         });
      }
      
      public static function displayChallenge(g:int, t:TextField, b1:Object, b2:Object) : void
      {
         if(!LocalTopPolicy.isLocal())
         {
            return;
         }
         b1.buttonIsEnabled(false);
         b2.buttonIsEnabled(false);
         if(t.width < 300)
         {
            t.x -= 61;
         }
         t.width = 310;
         t.height = 44;
         t.multiline = true;
         t.wordWrap = true;
         t.text = "正在读取今日挑战次数…";
         refresh(function(s:Object):void
         {
            if(!t || !t.stage)
            {
               return;
            }
            var r:Object = validGroup(s,g);
            if(!r)
            {
               t.text = "挑战次数读取失败，请重新打开";
               return;
            }
            b1.currentPage = 0;
            b2.currentPage = 0;
            b1.buttonIsEnabled(true);
            b2.buttonIsEnabled(true);
            t.text = "免费剩余 " + r.freeRemain + "/2（普通/噩梦共用）\n额外挑战200点券，开始前确认";
            t.defaultTextFormat = new TextFormat("Microsoft YaHei",14,16776960,true);
            t.setTextFormat(t.defaultTextFormat);
         });
      }
      
      public static function start(id:int, close:Function) : Boolean
      {
         var entry:String;
         if(!LocalTopPolicy.isLocal() || !group(id))
         {
            return false;
         }
         if(starting)
         {
            return true;
         }
         entry = group(id) == 20 ? "fightGm2" : "zhongYuanJie";
         if(!LocalTopPolicy.allowed(entry))
         {
            alert(LocalTopPolicy.lockedText(entry));
            return true;
         }
         if(!cls("com.ywxgame.models.manager.FightPowerManager").getIns().checkFightPowerById(id))
         {
            return true;
         }
         starting = true;
         pendingId = 0;
         pendingCost = 0;
         refresh(function(s:Object):void
         {
            var cost:int;
            var enter:Function;
            var r:Object = validGroup(s,group(id));
            starting = false;
            if(!r)
            {
               alert("无法读取挑战次数，请重新打开活动后再试");
               return;
            }
            cost = r.freeRemain > 0 ? 0 : 200;
            enter = function():void
            {
               if(starting)
               {
                  return;
               }
               starting = true;
               pendingId = id;
               pendingCost = cost;
               cls("models.managers.ModelManager").getCanIn(id,function(result:Object):void
               {
                  starting = false;
                  if(!result || result.code != 200)
                  {
                     pendingId = 0;
                     pendingCost = 0;
                     return;
                  }
                  close();
                  cls("models.managers.CommandModelManager").goToBattle(id,cls("models.managers.UserModelManager").getIns().getCurretPlayerInfo().pMode,false,1,null);
               });
            };
            if(cost == 0)
            {
               enter();
            }
            else
            {
               proxy().againSure(0,"今日2次免费挑战已用完（普通与噩梦共用）。\n本次额外挑战消耗200点券，进入成功时扣除。是否继续？").backFunction = enter;
            }
         });
         return true;
      }
      
      public static function redirectReplay(id:int, kind:String) : Boolean
      {
         if(LocalTopPolicy.isLocal() && cls("localfix.LocalDailyUI").redirectReplay(id,kind))
         {
            return true;
         }
         if(!LocalTopPolicy.isLocal() || !group(id))
         {
            return false;
         }
         cls("com.wdcgame.frame.ApplicationFacade").getInstance().sendNotification("CMD_AGAIN_FIGHT",id,kind);
         return true;
      }
      
      public static function replay(note:Object, facade:Object) : Boolean
      {
         var kind:String;
         var entry:String;
         var cancel:Function;
         var id:int = int(note ? int(note.getBody()) : 0);
         if(!LocalTopPolicy.isLocal() || !group(id))
         {
            return false;
         }
         if(starting)
         {
            return true;
         }
         kind = String(note.getType());
         entry = group(id) == 20 ? "fightGm2" : "zhongYuanJie";
         cancel = function():void
         {
            starting = false;
            pendingId = 0;
            pendingCost = 0;
            if(kind == "fromSetReplay")
            {
               cls("models.managers.CommandModelManager").resume();
            }
            else if(kind == "fromBattleRePlay")
            {
               cls("models.managers.CommandModelManager").exitBattle();
               cls("models.managers.CommandModelManager").gtoToLastTown();
            }
         };
         if(!LocalTopPolicy.allowed(entry))
         {
            alert(LocalTopPolicy.lockedText(entry));
            cancel();
            return true;
         }
         if(!cls("com.ywxgame.models.manager.FightPowerManager").getIns().checkFightPowerById(id))
         {
            cancel();
            return true;
         }
         starting = true;
         pendingId = 0;
         pendingCost = 0;
         refresh(function(s:Object):void
         {
            var cost:int;
            var enter:Function;
            var warning:Object;
            var r:Object = validGroup(s,group(id));
            if(!r)
            {
               cancel();
               alert("无法读取挑战次数，请重新打开活动后再试");
               return;
            }
            cost = r.freeRemain > 0 ? 0 : 200;
            enter = function():void
            {
               var gateway:Class = null;
               starting = false;
               pendingId = id;
               pendingCost = cost;
               if(kind == "fromBattleRePlay" || kind == "fromSetReplay")
               {
                  gateway = getDefinitionByName("models.vo.GateWayParam") as Class;
                  facade.sendNotification("CMD_EXIT_BATTLE_TO_OTHER_BATTLE_SERVER",new gateway(4,id,null,false));
               }
               else
               {
                  cls("models.managers.CommandModelManager").goToBattle(id,cls("models.managers.UserModelManager").getIns().getCurretPlayerInfo().pMode,false,1,null);
               }
               facade.sendNotification("CLOSE_MODULE");
            };
            if(cost == 0)
            {
               enter();
            }
            else
            {
               warning = proxy().againSure(0,"今日2次免费挑战已用完（普通与噩梦共用）。\n再次挑战消耗200点券，进入成功时扣除。是否继续？",false,cancel);
               warning.backFunction = enter;
               warning.cancelFunction = cancel;
            }
         });
         return true;
      }
      
      public static function decorateRequest(req:Object) : void
      {
         var id:int = 0;
         if(!LocalTopPolicy.isLocal() || !req)
         {
            return;
         }
         cls("localfix.LocalDailyUI").decorateRequest(req);
         if(req.route == "scene.copyHandler.createSinglePlayerCopy")
         {
            session = "";
            id = int(req.param ? int(req.param.mid) : 0);
            sessionMid = group(id) ? id : 0;
            if(group(id) && req.param)
            {
               req.param.localActivityCost = pendingId == id ? pendingCost : 0;
            }
            pendingId = 0;
            pendingCost = 0;
         }
         else if(req.route == "scene.copyHandler.finishSingleCopy" && session && group(sessionMid) && req.param)
         {
            req.param.localActivitySession = session;
         }
         else if(req.route == "scene.userHandler.enterScene" || String(req.route).indexOf("entry") >= 0)
         {
            session = "";
            sessionMid = 0;
            pendingId = 0;
            pendingCost = 0;
            starting = false;
            state = null;
         }
      }
      
      public static function acceptCreate(r:Object) : void
      {
         if(!LocalTopPolicy.isLocal())
         {
            return;
         }
         cls("localfix.LocalDailyUI").acceptCreate(r);
         starting = false;
         session = r && r.code == 200 && r.localActivitySession ? String(r.localActivitySession) : "";
         if(!session)
         {
            sessionMid = 0;
         }
         if(r && r.localActivityChallenge)
         {
            state = r.localActivityChallenge;
         }
      }
      
      public static function initGiftIds() : void
      {
         cls("modules.giftBag.model.GiftBagProxy").ids = [2021,2022,2023];
      }
      
      public static function hasGift() : Boolean
      {
         if(!LocalTopPolicy.allowed("giftBag"))
         {
            return false;
         }
         var a:Object = cls("com.ywxgame.models.manager.ActivityManager").getIns();
         return a.getRewardNum(2021) <= 0 || a.getRewardNum(2022) <= 0 || a.getRewardNum(2023) <= 0;
      }
      
      private static function text(parent:DisplayObjectContainer, x:Number, y:Number, w:Number, h:Number, s:String, size:int = 18, color:uint = 7025946) : TextField
      {
         var t:TextField = new TextField();
         t.x = x;
         t.y = y;
         t.width = w;
         t.height = h;
         t.multiline = true;
         t.wordWrap = true;
         t.selectable = false;
         t.mouseEnabled = false;
         t.defaultTextFormat = new TextFormat("Microsoft YaHei",size,color,true);
         t.text = s;
         parent.addChild(t);
         return t;
      }
      
      public static function giftInfo(panel:DisplayObjectContainer) : void
      {
         var d:DisplayObject = null;
         for each(var name:String in ["btn_qq","btn_qzone"])
         {
            d = panel.getChildByName(name);
            if(d)
            {
               d.visible = false;
            }
         }
         var old:DisplayObject = panel.getChildByName("localGiftRules");
         if(old)
         {
            panel.removeChild(old);
         }
      }
      
      public static function giftItem(id:int, button:Object, time:TextField) : void
      {
         var old:DisplayObject = null;
         var t:TextField = null;
         var claimed:Boolean = cls("com.ywxgame.models.manager.ActivityManager").getIns().getRewardNum(id) > 0;
         var supported:Boolean = id >= 2021 && id <= 2023;
         button.currentPage = 0;
         button.buttonIsEnabled(supported && !claimed);
         time.text = "每档限领一次";
         var mc:DisplayObjectContainer = button.buttonmc as DisplayObjectContainer;
         if(mc)
         {
            old = mc.getChildByName("localGiftLabel");
            if(old)
            {
               mc.removeChild(old);
            }
            t = text(mc,2,2,Math.max(86,mc.width - 4),Math.max(26,mc.height - 4),claimed ? "已领取" : "免费领取",18,claimed ? 9140062 : 7549696);
            t.name = "localGiftLabel";
            t.background = true;
            t.backgroundColor = claimed ? 14074530 : 16766064;
            t.defaultTextFormat = new TextFormat("Microsoft YaHei",18,claimed ? 9140062 : 7549696,true,null,null,null,null,"center");
            t.setTextFormat(t.defaultTextFormat);
         }
      }
      
      public static function claimGift(p:Object, data:Object) : void
      {
         if(!data || !LocalTopPolicy.allowed("giftBag"))
         {
            alert("尚未满足奋进礼包的解锁条件");
            return;
         }
         var id:int = int(data.activeId);
         if(id < 2021 || id > 2023)
         {
            return;
         }
         if(cls("com.ywxgame.models.manager.ActivityManager").getIns().getRewardNum(id) > 0)
         {
            alert("当前存档已领取这组礼包");
            return;
         }
         p.getReward({"activeId":id});
      }
      
      public static function toolbar(name:String, host:DisplayObjectContainer, p:Object) : Boolean
      {
         if(!LocalTopPolicy.isLocal())
         {
            return false;
         }
         if(LocalTopPolicy.menuUnavailable(name))
         {
            Object(host).closeFightMenu();
            return true;
         }
         if(name == "dailyFight" || name == "starBox")
         {
            for each(var button:Object in Object(host).simpleteButtons)
            {
               if(button.name == name)
               {
                  if(name == "dailyFight")
                  {
                     Object(host).openFightDaily(button);
                  }
                  else
                  {
                     Object(host).openFightFun(button);
                  }
                  return true;
               }
            }
            return false;
         }
         if(name == "btn_sgzz")
         {
            Object(host).closeFightMenu();
            cls("localfix.LocalDailyUI").open(host,1);
            return true;
         }
         if(name != "btn_hd")
         {
            return false;
         }
         Object(host).closeFightMenu();
         showNavigation(host,p);
         return true;
      }
      
      private static function closeNavigation() : void
      {
         if(nav && nav.parent)
         {
            nav.parent.removeChild(nav);
         }
         nav = null;
      }
      
      private static function navButton(parent:Sprite, x:Number, y:Number, w:Number, h:Number, label:String, detail:String, enabled:Boolean, action:Function) : void
      {
         var b:Sprite = new Sprite();
         b.x = x;
         b.y = y;
         b.graphics.beginFill(enabled ? 16372364 : 13222059);
         b.graphics.lineStyle(2,11237436);
         b.graphics.drawRoundRect(0,0,w,h,12);
         b.graphics.endFill();
         b.buttonMode = enabled;
         text(b,15,8,w - 25,30,label,20);
         text(b,15,42,w - 25,h - 44,detail,13,enabled ? 7755069 : 7104090);
         parent.addChild(b);
         if(enabled)
         {
            b.addEventListener("click",function(e:MouseEvent):void
            {
               e.stopImmediatePropagation();
               action();
            });
         }
      }
      
      private static function showNavigation(host:DisplayObjectContainer, p:Object) : void
      {
         var i:int = 0;
         closeNavigation();
         if(!host.stage)
         {
            return;
         }
         nav = new Sprite();
         var center:Point = host.globalToLocal(new Point(host.stage.stageWidth / 2,host.stage.stageHeight / 2));
         nav.x = center.x - 450;
         nav.y = center.y - 248;
         nav.graphics.beginFill(1518906,0.97);
         nav.graphics.drawRoundRect(0,0,900,496,16);
         nav.graphics.endFill();
         host.addChild(nav);
         text(nav,26,17,620,40,"单机活动",26,16769956);
         navButton(nav,796,15,80,42,"关闭","",true,closeNavigation);
         var entries:Array = [["signinMonth","每日签到","签到领奖"],["shopMore","兑换商店","使用材料与货币兑换"],["starSeal","诸星封印","原关卡与捕捉玩法"],["cardHouse","藏宝洞","我的关卡、地形与招妖幡"],["fightGm2","GM切磋","每日免费2次；额外200点券"],["zhongYuanJie","中元驱邪","每日免费2次；额外200点券"],["giftBag","奋进礼包","每个存档每组免费领取一次"],["monthCard","超值月卡","按存档购买与每日领取"],["petElfLottery","真灵聚灵池","材料抽取与心愿保底"],["jumpOneJump","七夕跳一跳","蓄力跳跃与距离奖励"]];
         entries.push(["double11","限时抢购","按存档每日限购"],["threeHit","三打白骨精","消除挑战与骨头币兑换"]);
         entries.push(["growth","成长之路","基础版：活跃任务与成长参考"],["achieve","成就","基础版：已支持项目与积分奖励"]);
         entries.push(["dailyFight","日常挑战","九宫、十殿、天树王、福禄寿、森林"],["btn_sgzz","时光之舟","离线寻回与挑战次数兑换"]);
         i = 0;
         while(i < entries.length)
         {
            addEntry(nav,p,entries[i],i);
            i++;
         }
         text(nav,26,455,852,26,"仅展示已接入的单机活动；达到原解锁条件后可进入。",14,15062459);
      }
      
      private static function addEntry(parent:Sprite, p:Object, row:Array, i:int) : void
      {
         var name:String = String(row[0]);
         var open:Boolean = LocalTopPolicy.allowed(name);
         navButton(parent,24 + i % 4 * 216,76 + int(i / 4) * 91,204,80,String(row[1]),open ? String(row[2]) : LocalTopPolicy.lockedText(name),open,function():void
         {
            if(!LocalTopPolicy.allowed(name))
            {
               return;
            }
            closeNavigation();
            if(name == "giftBag")
            {
               p.openModule("giftBag","SCHOOL_OPEN_OPEN");
            }
            else if(name == "cardHouse")
            {
               p.openModule("npcTalk",{"npcId":2510});
            }
            else if(name == "fightGm2" || name == "zhongYuanJie")
            {
               p.openModule("activityAlone",name);
            }
            else
            {
               p.openModule(name);
            }
         });
      }
   }
}

