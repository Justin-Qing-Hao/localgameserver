package localfix
{
   import flash.utils.getDefinitionByName;
   import flash.utils.setTimeout;
   
   public final class LocalBagCapacityUI
   {
      
      private static var lastBag:Object;
      
      private static var busy:Object;
      
      private static var generation:int;
      
      public function LocalBagCapacityUI()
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
      
      private static function owner() : Object
      {
         return cls("models.managers.UserModelManager").getIns().playerUserVo1;
      }
      
      private static function rid() : String
      {
         return String(cls("modules.utils.Unify").rid);
      }
      
      private static function same(o:Object, r:String) : Boolean
      {
         return owner() === o && rid() == r;
      }
      
      private static function warn(s:String) : void
      {
         cls("modules.utils.CreateComponent").createAutoWarnBar(s);
      }
      
      private static function notify() : void
      {
         cls("com.wdcgame.frame.ApplicationFacade").getInstance().sendNotification("UPDATE_ITEM");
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
      
      private static function clone(v:Object) : Object
      {
         return JSON.parse(JSON.stringify(v));
      }
      
      private static function number(v:Object, floorValue:int) : int
      {
         var n:Number = Number(v);
         return isFinite(n) && n >= floorValue && n <= 2147483647 ? int(n) : floorValue;
      }
      
      public static function normalize(b:Object) : Object
      {
         if(!isLocal() || !b)
         {
            return b;
         }
         var groups:Array = [["equipBagMax",500],["fashionBagMax",500],["itemBagMax",500],["consumablesBagMax",500],["featherBagMax",24],["itemWarehouseMax",250],["consumablesWarehouseMax",250],["superWareHouseItemBagMax",25],["superWareHouseConsumablesBagMax",25],["runeBagMax",96],["formationFlagBagMax",120],["petElfBagMax",40],["petBagMax",43],["magicWeaponBagMax",999]];
         for each(var p:Array in groups)
         {
            b[p[0]] = number(b[p[0]],p[1]);
         }
         lastBag = b;
         var C:Object = cls("models.configs.CommonConfig");
         C.packMaxNum = Math.max(b.equipBagMax,b.fashionBagMax,b.itemBagMax,b.consumablesBagMax);
         C.wareHouseMaxNum = Math.max(b.itemWarehouseMax,b.consumablesWarehouseMax);
         C.superPackageNumMax = Math.max(b.superWareHouseItemBagMax,b.superWareHouseConsumablesBagMax);
         C.featherMaxNum = b.featherBagMax;
         C.runeMaxNum = b.runeBagMax;
         C.formationFlagMaxNum = b.formationFlagBagMax;
         C.petElfMaxNum2 = b.petElfBagMax;
         pets();
         return b;
      }
      
      public static function restore(bm:Object) : void
      {
         if(isLocal() && bm)
         {
            bm.type ||= "equipment";
         }
      }
      
      public static function select(bm:Object, types:Object, bar:Object) : void
      {
         if(!isLocal() || !bm || !types || !bar)
         {
            return;
         }
         var index:int = int(bar.tabbarIndex);
         if(index >= 0 && index < types.length && bm.type != types[index])
         {
            bm.type = types[index];
         }
      }
      
      public static function pets() : void
      {
         if(!isLocal())
         {
            return;
         }
         var v:Object = cls("models.managers.VipModelManager").getIns().vipVo;
         if(v)
         {
            v.petPackageNum = 25;
         }
         cls("models.configs.CommonConfig").petMaxNum = lastBag ? number(lastBag.petBagMax,43) - 25 : 18;
      }
      
      public static function expansion(r:Object) : Object
      {
         if(!isLocal() || !r)
         {
            return r;
         }
         var keys:Array = [null,"equipBagMax","itemBagMax","consumablesBagMax","fashionBagMax","itemWarehouseMax","consumablesWarehouseMax","featherBagMax","runeBagMax","formationFlagBagMax","petElfBagMax"];
         var limits:Array = [0,500,500,500,500,250,250,24,96,120,40];
         var t:int = int(r.type);
         if(t > 0 && t < keys.length)
         {
            r.newMax = number(lastBag ? lastBag[keys[t]] : null,Math.max(limits[t],number(r.newMax,limits[t])));
         }
         return r;
      }
      
      private static function valid(r:Object) : Boolean
      {
         var m:Object = r ? r.localBagCapacity : null;
         return r && r.code == 200 && r.bag && m && m.version == 1 && m.owner && String(m.record) == rid() && isFinite(Number(m.sequence)) && Number(m.sequence) >= 0;
      }
      
      private static function accept(r:Object) : void
      {
         var bm:Object = null;
         bm = cls("com.ywxgame.models.manager.BagModelManager").getIns();
         var type:String = bm.type;
         bm.initData(r.bag);
         bm.type = type || "equipment";
         cls("com.ywxgame.models.manager.EveryWeekSetting").getIns().initData(r);
         notify();
      }
      
      private static function request(route:String, q:Object, o:Object, id:String, serial:int, ok:Function, fail:Function) : void
      {
         var finished:Boolean = false;
         var attempts:int = 0;
         var round:int = 0;
         var eligible:Function = function():Boolean
         {
            return !finished && same(o,id) && busy && busy.serial == serial && serial == generation;
         };
         var failure:Function = function(r:Object = null):void
         {
            if(!eligible())
            {
               return;
            }
            finished = true;
            round = round + 1;
            fail(r);
         };
         var send:Function = function():void
         {
            var C:Class;
            var proxy:Object;
            var mine:int;
            if(!eligible())
            {
               return;
            }
            attempts = attempts + 1;
            mine = ++round;
            C = cls("models.proxys.RequestProxy") as Class;
            proxy = new C();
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
               finished = true;
               round = round + 1;
               ok(r);
            },clone(q),function(r:Object):void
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
               if(attempts < 2)
               {
                  send();
               }
               else
               {
                  failure();
               }
            },10000);
         };
         send();
      }
      
      public static function transfer(action:String, p:Object) : void
      {
         var id:String;
         var o:Object;
         var serial:int;
         var count:int;
         var index:int;
         var item:int;
         var syncFail:Function;
         if(!isLocal())
         {
            return;
         }
         o = owner();
         id = rid();
         if(busy && same(busy.owner,busy.rid))
         {
            warn("仓库存取处理中，请稍候");
            return;
         }
         // 普通仓库传入封闭的 ItemVo，只有至尊仓库的数量选择结果使用 itemId。
         // 先检查字段再锁定请求，避免读取不存在的属性后界面一直等待。
         item = p && "itemId" in p ? int(p.itemId) : (p && "id" in p ? int(p.id) : 0);
         count = p && "count" in p ? int(p.count) : 0;
         if(item <= 0 || count <= 0)
         {
            notify();
            warn("物品信息已变化，请重新选择");
            return;
         }
         index = int(cls("controllers.ClickRoleHead").index);
         serial = ++generation;
         busy = {
            "owner":o,
            "rid":id,
            "serial":serial
         };
         syncFail = function(r:Object = null):void
         {
            if(serial != generation || !same(o,id))
            {
               return;
            }
            busy = null;
            notify();
            warn(r && (r.error || r.msg) ? String(r.error || r.msg) : "背包回复未确认，请重新打开仓库刷新");
         };
         request("scene.recordHandler.getLocalBag",{"localRecord":id},o,id,serial,function(snapshot:Object):void
         {
            var m:Object;
            var q:Object;
            m = snapshot.localBagCapacity;
            q = {
               "itemId":item,
               "count":count,
               "index":index,
               "localRecord":id,
               "localOwner":m.owner,
               "localSequence":Number(m.sequence) + 1,
               "localRequest":uid()
            };
            request("scene.recordHandler." + action,q,o,id,serial,function(r:Object):void
            {
               busy = null;
               accept(r);
            },function(r:Object = null):void
            {
               var message:String = r && (r.error || r.msg) ? String(r.error || r.msg) : "存取回复未确认，正在同步已保存的背包";
               request("scene.recordHandler.getLocalBag",{"localRecord":id},o,id,serial,function(current:Object):void
               {
                  busy = null;
                  accept(current);
                  warn(message);
               },syncFail);
            });
         },syncFail);
      }
   }
}

