package localfix
{
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   public final class LocalDouble11UI
   {
      
      private static var busy:Dictionary = new Dictionary(true);
      
      public function LocalDouble11UI()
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
      
      private static function alert(t:String) : void
      {
         cls("modules.utils.Unify").alert(0,t);
      }
      
      public static function index(data:Object) : int
      {
         return isLocal() ? 0 : int(data.localData);
      }
      
      public static function rows() : Array
      {
         var vo:Object = null;
         var ids:Array = [90003792,90003363,90003793,90003364,90003794,90003365,90003795,90003366,90003796,90003367,90003797,90003396,90003397,90003398,90003399,90003529,90003400,90003530,90003531,90003402,90003532,90003403,90003533,90003404,90003534,90003405,90003535,90003406,90003536,90003537,90003408,90003409,90003410,90003411,90003412,90003414,90003415,90003416,90003417,90003418,90003420,90003421,90003422,90003423,90003424,90003426,90003427,90003428,90003429,90003430,90003369,90003370,90003371,90003372,90003373,90003374,90003375,90003376,90003691,90003393,90003394,90003659,90003653,90003654,90003655,90003615,90003879,90003880,90003883,90003884,90003885,90003882,90003886,90003887,90003871,90003874,90003873,90003877,90003878,90003861,90003862,90003866,90003864,90003868,90003869,90003852,90003853,90003858,90003855,90003859,90003860,90003844,90003846,90003850,90003851,90003835,90003836,90003837,90003839,90003841,90003842,90003826,90003830,90003831,90003827,90003807,90003808,90003809,90003803,90003805
         ,90003800,90003811,90003812,90003813,90003814,90003815,90003816,90003817,90003818,90003819,90003820,90003821,90003822,90003823,90003824,90003784,90003786,90003775,90003777,90003771,90003760,90003479,90003480,90003743,90003735,90003436];
         var rows:Array = [];
         for each(var id:int in ids)
         {
            vo = cls("models.vo.module.ItemVoManager").getIns().getConfigVoById(id,"GlobalBuy");
            if(vo && (vo.roleConditions == 0 || cls("modules.utils.Unify").checkRole(vo.roleConditions)))
            {
               vo.globalBuyCount = 0;
               rows.push(vo);
            }
         }
         return rows;
      }
      
      private static function sync(r:Object) : void
      {
         var vo:Object = null;
         if(!r || r.code != 200 || !r.data)
         {
            return;
         }
         for(var id:String in r.data)
         {
            vo = cls("models.vo.module.ItemVoManager").getIns().getConfigVoById(int(id),"GlobalBuy");
            if(vo)
            {
               vo.globalBuyCount = int(r.data[id]);
            }
         }
      }
      
      public static function load(p:Object, rows:Array, done:Function) : void
      {
         var vo:Object;
         var ids:Array = [];
         for each(vo in rows)
         {
            ids.push(vo.id);
         }
         p.sendMessage("scene.shopHandler.getLimitShopInfo",function(r:Object):void
         {
            sync(r);
            done(r);
         },{"shopIds":ids});
      }
      
      public static function buy(p:Object, data:Object, done:Function) : void
      {
         var clear:Function;
         var always:Function;
         if(busy[p])
         {
            return;
         }
         busy[p] = true;
         clear = function(r:Object = null):void
         {
            busy[p] = false;
         };
         always = function(r:Object):void
         {
            if(!r || r.code != 200)
            {
               clear();
            }
         };
         p.sendMessage("scene.shopHandler.getLimitShopInfo",function(r:Object):void
         {
            var count:int;
            var id:int;
            var vo:Object;
            var cost:Number;
            var send:Function;
            var money:String;
            sync(r);
            cls("com.wdcgame.frame.ApplicationFacade").getInstance().sendNotification("UPDATE_ITEM");
            id = int(data.shopId);
            count = int(data.count || 1);
            if(!r || r.code != 200 || !r.localDouble11Token || !r.data || !r.data.hasOwnProperty(String(id)))
            {
               clear();
               alert("商品状态不可用，请刷新抢购清单");
               return;
            }
            if(count < 1 || count > int(r.data[String(id)]))
            {
               clear();
               alert("超过本档今日剩余限购次数");
               return;
            }
            vo = cls("models.vo.module.ItemVoManager").getIns().getConfigVoById(id,"GlobalBuy");
            cost = Number(vo.consume_count) * count;
            send = function(e:Object = null):void
            {
               p.sendMessage("scene.shopHandler.buyGlobalLimitShop",function(result:Object):void
               {
                  clear();
                  sync(result);
                  done(result);
               },{
                  "shopId":id,
                  "count":count,
                  "localDouble11Token":r.localDouble11Token
               },always,clear);
            };
            money = cls("modules.utils.Unify").getMoneyName(vo.consume_subType,false);
            p.againSure(0,"购买 " + vo.name + " ×" + int(vo.sell_count) * count + "，消耗 " + cost + money + "。\n本档今日剩余 " + r.data[String(id)] + " 次，北京时间0点重置。",false,clear).backFunction = send;
         },{},always,clear);
      }
      
      public static function unavailable() : void
      {
         alert("当前没有折扣券商品，领券功能暂未开放");
      }
      
      public static function time(t:Object, icon:Object) : void
      {
         t.text = "北京时间0点重置";
         t.textColor = 6258085;
         icon.visible = false;
      }
      
      public static function remaining(vo:Object) : int
      {
         return Math.max(0,int(vo.globalBuyCount));
      }
      
      public static function updateRemain(vo:Object, t:Object, icon:Object) : void
      {
         var n:int = remaining(vo);
         t.text = "本档今日剩余：" + n;
         icon.gotoAndStop(n > 0 ? 1 : 2);
         icon.visible = n <= 0;
      }
      
      private static function text(parent:DisplayObjectContainer, x:Number, y:Number, w:Number, h:Number, value:String, size:int) : TextField
      {
         var t:TextField = new TextField();
         t.x = x;
         t.y = y;
         t.width = w;
         t.height = h;
         t.multiline = true;
         t.selectable = false;
         t.mouseEnabled = false;
         t.defaultTextFormat = new TextFormat("Microsoft YaHei",size,7025946,true,null,null,null,null,"center");
         t.text = value;
         parent.addChild(t);
         return t;
      }
      
      public static function balance(panel:DisplayObjectContainer) : void
      {
         if(!isLocal() || !panel)
         {
            return;
         }
         var t:TextField = panel.getChildByName("localDouble11Yuanbao") as TextField;
         if(!t)
         {
            t = text(panel,445,531,200,23,"",16);
            t.name = "localDouble11Yuanbao";
         }
         t.text = "元宝：" + cls("modules.utils.Unify").yuanbao;
      }
      
      public static function label(panel:DisplayObjectContainer) : void
      {
         var title:Sprite;
         var b:Sprite;
         var recharge:Object;
         if(!isLocal() || !panel || panel.getChildByName("localDouble11Header"))
         {
            return;
         }
         title = new Sprite();
         title.name = "localDouble11Header";
         title.graphics.beginFill(16769204);
         title.graphics.drawRoundRect(80,12,800,92,12);
         title.graphics.endFill();
         panel.addChild(title);
         text(title,100,16,760,30,"限时抢购 · 每存档每日限购",22);
         text(title,100,49,580,45,"售价沿用原配置；不使用全服库存。\n北京时间0点重置，跨日后点击刷新。",14);
         b = new Sprite();
         b.x = 700;
         b.y = 56;
         b.graphics.beginFill(16760126);
         b.graphics.drawRoundRect(0,0,155,36,8);
         b.graphics.endFill();
         b.buttonMode = true;
         text(b,0,4,155,28,"刷新今日限购",16);
         b.addEventListener("click",function(e:MouseEvent):void
         {
            cls("com.wdcgame.frame.ApplicationFacade").getInstance().sendNotification("OPEN_DOUBLE_DISCOUNT");
         });
         title.addChild(b);
         recharge = panel.getChildByName("btn_recharge");
         if(recharge)
         {
            recharge.visible = false;
         }
      }
   }
}

