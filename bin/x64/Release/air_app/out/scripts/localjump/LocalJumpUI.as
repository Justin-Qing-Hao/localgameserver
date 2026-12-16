package localjump
{
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   
   public final class LocalJumpUI
   {
      
      private static var token:String = "";
      
      private static var readyToken:String = "";
      
      private static var proxy:Object;
      
      private static var facade:Object;
      
      private static var view:Object;
      
      private static var revived:int = 0;
      
      private static var busy:Boolean = false;
      
      private static var finished:Boolean = false;
      
      private static var generation:uint = 0;
      
      private static var retry:Sprite;
      
      private static var lives:TextField;
      
      public function LocalJumpUI()
      {
         super();
      }
      
      public static function link() : void
      {
      }
      
      private static function cls(n:String) : Object
      {
         return getDefinitionByName(n);
      }
      
      private static function alert(s:String) : void
      {
         cls("modules.utils.Unify").alert(0,s);
      }
      
      private static function send(p:Object, route:String, data:Object, done:Function) : void
      {
         var called:Boolean = false;
         var complete:Function = function(r:Object = null):void
         {
            if(called)
            {
               return;
            }
            called = true;
            done(r);
         };
         p.sendMessage("scene.activityHandler." + route,null,data,complete,complete);
      }
      
      private static function valid(r:Object) : Boolean
      {
         return r && r.code == 200;
      }
      
      private static function failed(r:Object) : void
      {
         alert(r && r.msg ? String(r.msg) : "本地服务暂未完成请求，请重试；不会重复发奖或扣费。");
      }
      
      private static function sync(r:Object) : void
      {
         if(valid(r))
         {
            cls("com.ywxgame.models.manager.EveryDaySetting").getIns().initData({"jumpFreeNum":r.jumpFreeNum});
         }
      }
      
      public static function refresh(t:TextField, b:Object, description:TextField) : void
      {
         var c:Class;
         description.x = 230;
         description.y = 330;
         description.width = 454;
         description.height = 84;
         description.multiline = true;
         description.wordWrap = false;
         description.selectable = false;
         description.mouseEnabled = false;
         description.defaultTextFormat = new TextFormat(null,15,6762520,true,null,null,null,null,"left",null,null,null,2);
         description.text = "按住鼠标或空格蓄力，松开跳跃。\n每20米得1个丝帕；200米另得心悦荷包。\n每日免费3次；每局免费复活3次。\n第4次失误结算；额外挑战100点券。";
         t.x = 230;
         t.y = 482;
         t.width = 454;
         t.height = 28;
         t.multiline = false;
         t.wordWrap = false;
         t.mouseEnabled = false;
         t.selectable = false;
         t.defaultTextFormat = new TextFormat(null,14,6762520,true,null,null,null,null,"center");
         t.text = "正在读取挑战次数…";
         c = getDefinitionByName("models.proxys.RequestProxy") as Class;
         send(new c(),"getLocalJump",{},function(r:Object):void
         {
            if(!t || !t.stage)
            {
               return;
            }
            if(valid(r) && r.localJump)
            {
               sync(r);
               t.text = "今日免费剩余：" + r.localJump.freeRemain + "/3";
               b.currentPage = r.localJump.freeRemain > 0 ? 0 : 1;
            }
            else
            {
               t.text = r && r.msg ? String(r.msg) : (r && r.error ? String(r.error) : "挑战次数读取失败，请关闭后重试");
            }
         });
      }
      
      public static function begin(p:Object, f:Object) : void
      {
         var epoch:uint;
         if(busy)
         {
            return;
         }
         proxy = p;
         facade = f;
         busy = true;
         epoch = ++generation;
         send(p,"getLocalJump",{},function(r:Object):void
         {
            var cost:int;
            var go:Function;
            var warn:Object;
            if(epoch != generation)
            {
               return;
            }
            if(!valid(r))
            {
               busy = false;
               f.sendNotification("WARN_CANCEL");
               failed(r);
               return;
            }
            sync(r);
            cost = r.localJump.freeRemain > 0 ? 0 : 100;
            go = function():void
            {
               if(epoch != generation)
               {
                  return;
               }
               send(p,cost > 0 ? "beginJumpWithTicket" : "beginJump",{"confirmedCost":cost},function(result:Object):void
               {
                  if(epoch != generation)
                  {
                     return;
                  }
                  busy = false;
                  if(!valid(result))
                  {
                     f.sendNotification("WARN_CANCEL");
                     failed(result);
                     return;
                  }
                  token = String(result.session);
                  readyToken = "";
                  revived = 0;
                  finished = false;
                  cls("modules.jumpOneJump.model.JOJProxy").meter = 0;
                  sync(result);
                  f.sendNotification("OPEN_JOJGAME");
               });
            };
            if(cost == 0)
            {
               go();
            }
            else
            {
               warn = p.againSure(0,"今日3次免费挑战已用完。本次挑战消耗100点券，游戏准备好后才扣除。是否继续？");
               warn.backFunction = go;
               warn.cancelFunction = function():void
               {
                  busy = false;
                  f.sendNotification("WARN_CANCEL");
               };
            }
         });
      }
      
      private static function button(parent:DisplayObjectContainer, x:int, label:String, fn:Function) : Sprite
      {
         var t:TextField;
         var b:Sprite = new Sprite();
         b.x = x;
         b.y = 8;
         b.graphics.beginFill(16766584);
         b.graphics.drawRoundRect(0,0,112,32,8);
         b.graphics.endFill();
         b.buttonMode = true;
         t = new TextField();
         t.width = 112;
         t.height = 30;
         t.mouseEnabled = false;
         t.defaultTextFormat = new TextFormat("Microsoft YaHei",15,6765335,true,null,null,null,null,"center");
         t.text = label;
         b.addChild(t);
         parent.addChild(b);
         b.addEventListener("click",function(e:MouseEvent):void
         {
            e.stopImmediatePropagation();
            fn();
         });
         return b;
      }
      
      public static function init(v:Object, resume:Function) : Boolean
      {
         var old:Object;
         var bar:Sprite;
         var expected:String;
         if(token != "" && readyToken == token)
         {
            return false;
         }
         view = v;
         old = v.getChildByName("localJumpControls");
         if(old)
         {
            v.removeChild(old);
         }
         bar = new Sprite();
         bar.name = "localJumpControls";
         v.addChild(bar);
         button(bar,820,"退出本次",function():void
         {
            if(busy)
            {
               alert("请求处理中，请稍候");
               return;
            }
            abandon();
            v.removeFromParent();
         });
         retry = button(bar,700,"重试领取",function():void
         {
            finish();
         });
         retry.visible = false;
         lives = new TextField();
         lives.x = 580;
         lives.y = 44;
         lives.width = 340;
         lives.height = 30;
         lives.defaultTextFormat = new TextFormat("Microsoft YaHei",16,16777215,true);
         lives.text = "本局剩余免费复活：3/3";
         bar.addChild(lives);
         if(!token || !proxy)
         {
            alert("本次跳跃尚未准备好，请退出后重试");
            return true;
         }
         expected = token;
         busy = true;
         send(proxy,"readyJump",{"session":expected},function(r:Object):void
         {
            busy = false;
            if(expected != token)
            {
               return;
            }
            if(!valid(r))
            {
               failed(r);
               return;
            }
            readyToken = expected;
            sync(r);
            facade.sendNotification("CMD_CONSUME_ITEM",r);
            resume();
         });
         return true;
      }
      
      public static function death(distance:int, blood:Object, restore:Function, end:Function) : void
      {
         var expected:String;
         var attempt:Function;
         if(busy || finished || !token)
         {
            return;
         }
         busy = true;
         expected = token;
         attempt = function():void
         {
            send(proxy,"reviveJump",{
               "session":expected,
               "distance":distance,
               "seq":revived + 1
            },function(r:Object):void
            {
               var warn:Object;
               busy = false;
               if(expected != token)
               {
                  return;
               }
               if(!valid(r))
               {
                  warn = proxy.againSure(0,"复活请求失败，是否重试？取消将退出本次跳跃。");
                  warn.backFunction = function():void
                  {
                     busy = true;
                     attempt();
                  };
                  warn.cancelFunction = function():void
                  {
                     abandon();
                     if(view)
                     {
                        view.removeFromParent();
                     }
                  };
                  return;
               }
               revived = int(r.revived);
               blood.gotoAndStop(Math.min(blood.totalFrames - 1,revived + 1));
               if(lives)
               {
                  lives.text = "本局剩余免费复活：" + (3 - revived) + "/3";
               }
               if(r.exhausted)
               {
                  blood.gotoAndStop(blood.totalFrames);
                  end();
               }
               else
               {
                  restore();
               }
            });
         };
         attempt();
      }
      
      public static function finish() : void
      {
         var expected:String;
         if(busy || finished || !token || !proxy)
         {
            return;
         }
         busy = true;
         expected = token;
         send(proxy,"endJump",{
            "session":token,
            "distance":int(cls("modules.jumpOneJump.model.JOJProxy").meter),
            "revived":revived
         },function(r:Object):void
         {
            busy = false;
            if(expected != token)
            {
               return;
            }
            if(!valid(r))
            {
               if(retry)
               {
                  retry.visible = true;
               }
               failed(r);
               return;
            }
            finished = true;
            sync(r);
            facade.sendNotification("CMD_GIVE_ITEM",r);
            facade.sendNotification("CMD_SHOW_ITEM_GAME_OVER",r);
            token = "";
            readyToken = "";
            if(retry)
            {
               retry.visible = false;
            }
         });
      }
      
      public static function abandon() : void
      {
         var prior:String;
         generation++;
         prior = token;
         token = "";
         readyToken = "";
         busy = false;
         finished = true;
         revived = 0;
         if(prior && proxy)
         {
            send(proxy,"abandonJump",{"session":prior},function(r:Object):void
            {
            });
         }
      }
   }
}

