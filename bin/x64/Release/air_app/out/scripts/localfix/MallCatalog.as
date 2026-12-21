package localfix
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.utils.getDefinitionByName;
   
   public final class MallCatalog
   {
      
      public function MallCatalog()
      {
         super();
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
      
      private static function compatible(row:Object) : Boolean
      {
         if(row.sell_type != "equipment" && row.sell_type != "fashion")
         {
            return true;
         }
         var cfg:Object = definition(row);
         var role:int = cfg && cfg.hasOwnProperty("roleConditions") ? int(cfg.roleConditions) : int(row.roleConditions);
         if(cfg && cfg.hasOwnProperty("part") && ["armet","armour","glove","caliga"].indexOf(String(cfg.part)) >= 0)
         {
            role = 0;
         }
         return role == 0 || role == roleNumber();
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
         data["_localInitialQuery"] = query;
         type("modules.mall.utils.MallConst").isRecommend = !search && kind == "btn_tj";
         var mall:Object = factory.create(renderKind);
         view.addChild(DisplayObject(mall));
         mall.setMallData(data);
         mall.newAddEventListener("event-click",onClick);
         return mall;
      }
      
      // 沿用当前角色、全部部位的默认范围，保留点券商城的原有搜索、排序和限购展示。
      public static function filter(input:Array) : Array
      {
         if(input == null)
         {
            return [];
         }
         var results:Array = [];
         var query:String = queryText(input["_localInitialQuery"]).toLowerCase();
         // 仅遍历数字下标，跳过搜索关键字等附加字段。
         for(var i:int = 0; i < input.length; i++)
         {
            var row:Object = input[i];
            if(compatible(row) && (query.length == 0 || String(row.name).toLowerCase().indexOf(query) >= 0))
            {
               results.push(row);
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
         return available.concat(exhausted);
      }
   }
}
