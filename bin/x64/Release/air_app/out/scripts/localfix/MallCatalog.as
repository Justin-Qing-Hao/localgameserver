package localfix
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   
   public final class MallCatalog
   {
      
      private static const LABELS:Array = ["全部","装备","时装","法宝","材料","消耗品","礼包","宝石","灵宠","幻兽","翅膀羽毛","符文阵旗","其他"];
      
      private static const FAIRY_ITEMS:Array = [101025041,101025042,101025043,101025044,101025045,101035001,101035002,101036001,101036002,101036003,101036004,101036005,101036006,101036007,101036008,101036009,101036010,101036011,101036012,101036013,101036014,101036015,101036016,101036017,101036018,101036019,101036020,101036021,101036022,101036023,101042001,101042002,101042003,101042004,101042005,101042006];
      
      private static const ROLES:Array = ["全部角色","当前角色","孙悟空","唐三藏","小龙女","二郎神","猪八戒","沙悟净","小白龙","瑶瑶"];
      
      private static const PARTS:Array = ["全部部位","武器","头盔","衣服","饰品","法宝","翅膀","灵宠装备","真灵"];
      
      private static var preferences:Object = {};
      
      public function MallCatalog()
      {
         super();
      }
      
      private static function record() : String
      {
         return String(type("modules.utils.Unify").rid);
      }
      
      private static function roleNumber() : int
      {
         var p:Object = type("models.managers.UserModelManager").getIns().playerUserVo1;
         return p ? int(p.charId) % 10 : 0;
      }
      
      private static function definition(row:Object) : Object
      {
         var names:Object = {
            "equipment":"Equipment",
            "fashion":"Fashion",
            "amulet":"Magicweapon",
            "pet":"Pet",
            "petElf":"PetElf",
            "wing":"WingId"
         };
         var table:String = names[String(row.sell_type)];
         var u:Object = type("modules.utils.Unify");
         return table && u.hasVo(row.sell_subType,table) ? u.vo(row.sell_subType,table) : null;
      }
      
      private static function compatible(row:Object, selection:int) : Boolean
      {
         if(selection == 0 || row.sell_type != "equipment" && row.sell_type != "fashion")
         {
            return true;
         }
         var cfg:Object = definition(row);
         var role:int = cfg && cfg.hasOwnProperty("roleConditions") ? int(cfg.roleConditions) : int(row.roleConditions);
         if(cfg && cfg.hasOwnProperty("part") && ["armet","armour","glove","caliga"].indexOf(String(cfg.part)) >= 0)
         {
            role = 0;
         }
         var chosen:int = int(selection == 1 ? roleNumber() : selection - 1);
         return role == 0 || role == chosen;
      }
      
      private static function partOf(row:Object) : String
      {
         var kind:String = String(row.sell_type);
         var cfg:Object = definition(row);
         var part:String = cfg && cfg.hasOwnProperty("part") ? String(cfg.part) : "";
         if(kind == "amulet")
         {
            return "法宝";
         }
         if(kind == "wing")
         {
            return "翅膀";
         }
         if(kind == "petElf")
         {
            return "真灵";
         }
         if(kind != "equipment" && kind != "fashion")
         {
            return "";
         }
         if(part == "weapon" || part == "fashionWeapon")
         {
            return "武器";
         }
         if(part == "helmet" || part == "fashionHelmet")
         {
            return "头盔";
         }
         if(part == "armor" || part == "fashionArmor")
         {
            return "衣服";
         }
         if(part == "ornament")
         {
            return "饰品";
         }
         if(["armet","armour","glove","caliga"].indexOf(part) >= 0)
         {
            return "灵宠装备";
         }
         return "";
      }
      
      private static function filterButton(text:String, w:int, h:int, action:Function) : Sprite
      {
         var label:TextField;
         var button:Sprite = new Sprite();
         button.buttonMode = true;
         button.mouseChildren = false;
         button.graphics.lineStyle(1,11298608);
         button.graphics.beginFill(16766313);
         button.graphics.drawRoundRect(0,0,w,h,4,4);
         button.graphics.endFill();
         label = new TextField();
         label.defaultTextFormat = new TextFormat("Microsoft YaHei",11,6233605,true,null,null,null,null,"center");
         label.width = w;
         label.height = h;
         label.y = 3;
         label.text = text;
         label.mouseEnabled = false;
         button.addChild(label);
         button.addEventListener("click",function(e:MouseEvent):void
         {
            e.stopPropagation();
            action();
         });
         return button;
      }
      
      private static function controls(view:Object, state:MovieClip) : void
      {
         var panel:Sprite;
         var part:int;
         var role:int;
         var owner:String;
         var open:Function;
         var roleButton:Sprite;
         var partButton:Sprite;
         var prior:DisplayObject = state.getChildByName("selectors");
         if(prior)
         {
            state.removeChild(prior);
         }
         panel = new Sprite();
         panel.name = "selectors";
         state.addChild(panel);
         role = int(state["role"]);
         part = int(state["part"]);
         owner = record();
         open = function(isRole:Boolean):void
         {
            var choices:Sprite;
            var title:TextField;
            var list:Array;
            var select:Function;
            var i:int;
            var option:Sprite;
            var close:Sprite;
            var old:DisplayObject = panel.getChildByName("choices");
            if(old)
            {
               panel.removeChild(old);
               return;
            }
            choices = new Sprite();
            choices.name = "choices";
            choices.x = 80;
            choices.y = 270;
            choices.graphics.lineStyle(2,11298608);
            choices.graphics.beginFill(16768688,0.99);
            choices.graphics.drawRoundRect(0,0,304,205,8,8);
            choices.graphics.endFill();
            title = new TextField();
            title.defaultTextFormat = new TextFormat("Microsoft YaHei",13,6233605,true);
            title.x = 12;
            title.y = 8;
            title.width = 260;
            title.height = 24;
            title.text = isRole ? "选择装备适用角色" : "选择装备部位";
            choices.addChild(title);
            list = isRole ? ROLES : PARTS;
            select = function(index:int):Function
            {
               return function():void
               {
                  if(record() != owner)
                  {
                     return;
                  }
                  var marker:Array = [];
                  marker[isRole ? "_localRole" : "_localPart"] = index;
                  view.setMallData(marker);
               };
            };
            for(i = 0; i < list.length; )
            {
               option = filterButton(String(list[i]),136,27,select(i));
               option.x = 10 + i % 2 * 148;
               option.y = 36 + int(i / 2) * 32;
               choices.addChild(option);
               i = i + 1;
            }
            close = filterButton("×",28,25,function():void
            {
               if(choices.parent)
               {
                  choices.parent.removeChild(choices);
               }
            });
            close.x = 269;
            close.y = 5;
            choices.addChild(close);
            panel.addChild(choices);
         };
         roleButton = filterButton(String(ROLES[role]),72,25,function():void
         {
            open(true);
         });
         roleButton.x = 2;
         roleButton.y = 474;
         panel.addChild(roleButton);
         partButton = filterButton(String(PARTS[part]),72,25,function():void
         {
            open(false);
         });
         partButton.x = 2;
         partButton.y = 503;
         panel.addChild(partButton);
      }
      
      public static function purchaseAllowed(data:Object) : Boolean
      {
         var row:Object = data ? data.vo : null;
         if(row && String(row.name).indexOf("【不可用】") >= 0)
         {
            type("modules.utils.Unify").alert(0,"此物品缺少本地使用配置，暂不可购买，未扣款");
            return false;
         }
         return true;
      }
      
      private static function type(name:String) : Object
      {
         return getDefinitionByName(name);
      }
      
      private static function queryText(value:Object) : String
      {
         return value == null ? "" : String(value).replace(/^\s+|\s+$/g,"");
      }
      
      private static function allAvailable() : Array
      {
         var facade:Object = type("com.wdcgame.frame.ApplicationFacade").getInstance();
         var proxy:Object = facade.retrieveProxy("MallProxy");
         return proxy == null ? null : proxy.seekMall("");
      }
      
      public static function installYuanbaoSearch(module:Object) : void
      {
         var bar:Sprite;
         var caption:TextField;
         var input:TextField;
         var search:Function;
         var all:Function;
         var makeButton:Function;
         if(module.getChildByName("__localYuanbaoSearch") != null)
         {
            return;
         }
         bar = new Sprite();
         bar.name = "__localYuanbaoSearch";
         bar.x = 420;
         bar.y = 109;
         caption = new TextField();
         caption.defaultTextFormat = new TextFormat("Microsoft YaHei",13,16771005,true);
         caption.width = 94;
         caption.height = 26;
         caption.y = 5;
         caption.text = "搜索全部商品";
         caption.mouseEnabled = false;
         bar.addChild(caption);
         input = new TextField();
         input.name = "query";
         input.type = "input";
         input.maxChars = 64;
         input.defaultTextFormat = new TextFormat("Microsoft YaHei",15,6437667);
         input.x = 96;
         input.y = 1;
         input.width = 200;
         input.height = 30;
         input.border = true;
         input.borderColor = 11368246;
         input.background = true;
         input.backgroundColor = 16771273;
         bar.addChild(input);
         search = function():void
         {
            module.newDispatchEvent("event-click",{
               "name":input.text,
               "type":0
            });
         };
         all = function():void
         {
            input.text = "";
            module.newDispatchEvent("event-click",{
               "name":"",
               "type":1
            });
         };
         makeButton = function(text:String, x:int, action:Function):void
         {
            var label:TextField;
            var button:Sprite = new Sprite();
            button.name = text == "搜索" ? "search" : "all";
            button.x = x;
            button.buttonMode = true;
            button.mouseChildren = false;
            button.graphics.lineStyle(1,11368246);
            button.graphics.beginFill(16239984);
            button.graphics.drawRoundRect(0,0,60,31,6,6);
            button.graphics.endFill();
            label = new TextField();
            label.defaultTextFormat = new TextFormat("Microsoft YaHei",14,6437667,true,null,null,null,null,"center");
            label.y = 4;
            label.width = 60;
            label.height = 25;
            label.text = text;
            label.mouseEnabled = false;
            button.addChild(label);
            button.addEventListener("click",function(e:MouseEvent):void
            {
               action();
            });
            bar.addChild(button);
         };
         makeButton("搜索",304,search);
         makeButton("全部",372,all);
         input.addEventListener("keyDown",function(e:KeyboardEvent):void
         {
            if(e.keyCode == 13)
            {
               search();
            }
         });
         input.addEventListener("change",function(e:Event):void
         {
            if(input.text.length == 0)
            {
               all();
            }
         });
         module.addChild(bar);
      }
      
      public static function clearYuanbaoSearch(module:Object) : void
      {
         var input:TextField = null;
         var bar:Sprite = module.getChildByName("__localYuanbaoSearch") as Sprite;
         if(bar != null)
         {
            input = bar.getChildByName("query") as TextField;
            if(input != null)
            {
               input.text = "";
            }
         }
      }
      
      public static function update(view:Object, input:Array, kind:String, factory:Object, oldMall:Object, removeMall:Function, onClick:Function) : Object
      {
         var context:MovieClip = view.getChildByName("__localMallContext") as MovieClip;
         if(context == null)
         {
            context = new MovieClip();
            context.name = "__localMallContext";
            context.visible = false;
            view.addChild(context);
         }
         if(input == null)
         {
            input = [];
         }
         var search:Boolean = kind == "__local_search__";
         var query:String = search ? queryText(input["_localQuery"]) : "";
         var source:Array = input;
         var renderKind:String = kind;
         if(search)
         {
            source = allAvailable();
            if(source == null)
            {
               source = context["source"] as Array;
            }
            if(source == null)
            {
               source = [];
            }
            renderKind = "btn_dj";
         }
         removeMall();
         context["source"] = source.concat();
         context["kind"] = renderKind;
         var data:Array = source.concat();
         data["_localUseCategories"] = renderKind != "btn_sz" && renderKind != "btn_zc";
         data["_localInitialQuery"] = query;
         type("modules.mall.utils.MallConst").isRecommend = !search && kind == "btn_tj";
         var mall:Object = factory.create(renderKind);
         view.addChild(DisplayObject(mall));
         mall.setMallData(data);
         mall.newAddEventListener("event-click",onClick);
         return mall;
      }
      
      public static function category(row:Object) : String
      {
         var sell:String = String(row.sell_type).toLowerCase();
         if(sell == "fashion")
         {
            return "时装";
         }
         if(sell == "rune" || sell == "formationFlag")
         {
            return "符文阵旗";
         }
         if(sell == "item" && FAIRY_ITEMS.indexOf(int(row.sell_subType)) >= 0)
         {
            return "幻兽";
         }
         if(sell == "equipment")
         {
            return "装备";
         }
         if(sell == "amulet")
         {
            return "法宝";
         }
         if(sell == "wing" || sell == "feather")
         {
            return "翅膀羽毛";
         }
         if(sell == "pet" || sell == "petelf")
         {
            return "灵宠";
         }
         var prop:Object = null;
         var unify:Object = type("modules.utils.Unify");
         if(sell == "item" && unify.hasVo(row.sell_subType,"Prop"))
         {
            prop = unify.vo(row.sell_subType,"Prop");
         }
         var n:int = int(prop == null ? 0 : int(prop.propType));
         if(n == 1030 || n == 1047)
         {
            return "翅膀羽毛";
         }
         if(n == 1035 || n == 1036 || n >= 1701 && n <= 1723)
         {
            return "灵宠";
         }
         if([1002,1003,1004,1005,1006,1007,1018,1046,1301].indexOf(n) >= 0)
         {
            return "材料";
         }
         if([1001,1008,1009,1010,1011,1012,1013,1014,1015,1016,1017].indexOf(n) >= 0)
         {
            return "消耗品";
         }
         if([1096,1097,1098,1099,1101,1102].indexOf(n) >= 0)
         {
            return "礼包";
         }
         if(n >= 1201 && n <= 1212)
         {
            return "宝石";
         }
         return "其他";
      }
      
      public static function filter(view:Object, input:Array, onClick:Function) : Array
      {
         var prefs:Object = null;
         var all:Array = null;
         var key:String = null;
         var ordinal:int = 0;
         var Button:Class = null;
         var chosen:Boolean = false;
         var skin:MovieClip = null;
         var label:TextField = null;
         var state:MovieClip = view.getChildByName("__localShopState") as MovieClip;
         if(state == null)
         {
            state = new MovieClip();
            state.name = "__localShopState";
            state["source"] = [];
            state["category"] = "全部";
            state["query"] = "";
            state["enabled"] = false;
            state["buttons"] = [];
            prefs = preferences[record()];
            state["role"] = prefs ? int(prefs.role) : 1;
            state["part"] = prefs ? int(prefs.part) : 0;
            view.addChild(state);
         }
         if(input == null)
         {
            input = [];
         }
         if(input.hasOwnProperty("_localQuery"))
         {
            state["query"] = queryText(input["_localQuery"]);
            if(input["_localResetCategory"] === true)
            {
               state["category"] = "全部";
            }
         }
         else if(input.hasOwnProperty("_localRole"))
         {
            state["role"] = Math.max(0,Math.min(ROLES.length - 1,int(input["_localRole"])));
         }
         else if(input.hasOwnProperty("_localPart"))
         {
            state["part"] = Math.max(0,Math.min(PARTS.length - 1,int(input["_localPart"])));
         }
         else if(input.hasOwnProperty("_localCategory"))
         {
            state["category"] = String(input["_localCategory"]);
            if(["装备","时装","法宝","翅膀羽毛"].indexOf(String(state["category"])) < 0)
            {
               state["part"] = 0;
            }
            if(state["category"] == "全部")
            {
               all = allAvailable();
               if(all != null)
               {
                  state["source"] = all.concat();
               }
               state["query"] = "";
            }
         }
         else
         {
            state["source"] = input.concat();
            state["category"] = "全部";
            state["query"] = queryText(input["_localInitialQuery"]);
            state["enabled"] = input["_localUseCategories"] === true;
         }
         var counts:Object = {};
         var totals:Object = {};
         for each(key in LABELS)
         {
            counts[key] = 0;
            totals[key] = 0;
         }
         var results:Array = [];
         var source:Array = state["source"] as Array;
         var query:String = String(state["query"]).toLowerCase();
         for each(var row:Object in source)
         {
            if(compatible(row,int(state["role"])))
            {
               if(!(int(state["part"]) > 0 && partOf(row) != String(PARTS[int(state["part"])])))
               {
                  key = category(row);
                  totals[key]++;
                  totals["全部"]++;
                  if(!(query.length > 0 && String(row.name).toLowerCase().indexOf(query) < 0))
                  {
                     counts[key]++;
                     counts["全部"]++;
                     if(state["enabled"] !== true || state["category"] == "全部" || state["category"] == key)
                     {
                        results.push(row);
                     }
                  }
               }
            }
         }
         var constants:Object = type("modules.mall.utils.MallConst");
         type("modules.utils.Unify").arraySortByParams(results,constants.isRecommend ? ["recommendOrder","order"] : ["order","recommendOrder"]);
         var available:Array = [];
         var exhausted:Array = [];
         var shop:Object = type("com.ywxgame.models.manager.ShopMallManager").getIns();
         for each(row in results)
         {
            if(shop.isLimit(row) && shop.getMallLimitCount(row) <= 0)
            {
               exhausted.push(row);
            }
            else
            {
               available.push(row);
            }
         }
         var buttons:Array = state["buttons"] as Array;
         for each(var button:Object in buttons)
         {
            button.newRemoveEventListener("event-up",onClick);
            button.removeEvent();
            button.removeFromParent(true);
         }
         buttons.length = 0;
         if(state["enabled"] === true)
         {
            ordinal = 0;
            Button = type("org.moon.sun.McButton") as Class;
            for each(key in LABELS)
            {
               if(!(key != "全部" && totals[key] == 0))
               {
                  chosen = state["category"] == key;
                  skin = new MovieClip();
                  skin.name = "localShopCategory";
                  skin.graphics.lineStyle(1,11298608);
                  skin.graphics.beginFill(chosen ? 16766313 : 11112503);
                  skin.graphics.drawRoundRect(0,0,72,23,4,4);
                  skin.graphics.endFill();
                  label = new TextField();
                  label.defaultTextFormat = new TextFormat("Microsoft YaHei",11,chosen ? 6233605 : 16771768,true,null,null,null,null,"center");
                  label.x = 1;
                  label.y = 2;
                  label.width = 70;
                  label.height = 21;
                  label.selectable = false;
                  label.mouseEnabled = false;
                  label.text = key + " " + counts[key];
                  skin.addChild(label);
                  button = new Button();
                  button.setSkin("button-movieclip",skin);
                  button.addChild(skin);
                  button.data["localCategory"] = key;
                  button.x = 2;
                  button.y = 132 + ordinal * 25;
                  button.isButtonModel = true;
                  skin.mouseChildren = false;
                  button.addEvent();
                  button.newAddEventListener("event-up",onClick);
                  state.addChild(DisplayObject(button));
                  buttons.push(button);
                  ordinal++;
               }
            }
         }
         preferences[record()] = {
            "role":int(state["role"]),
            "part":int(state["part"])
         };
         controls(view,state);
         return available.concat(exhausted);
      }
   }
}

