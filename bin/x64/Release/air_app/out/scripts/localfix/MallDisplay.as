package localfix
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   
   public final class MallDisplay
   {
      
      private static var states:Dictionary = new Dictionary(true);
      
      public function MallDisplay()
      {
         super();
      }
      
      public static function prepare(row:Object, item:Object, title:TextField = null, view:Object = null) : void
      {
         if(title && view && getQualifiedClassName(view) == "modules.mall.view::BuyItem")
         {
            fitName(title);
         }
         if(row.sell_type == "wing")
         {
            item.level = 1;
         }
      }
      
      public static function fitName(title:TextField) : void
      {
         var cut:String = null;
         title.autoSize = "none";
         title.width = 160;
         title.height = 23;
         title.wordWrap = false;
         var format:TextFormat = title.defaultTextFormat;
         format.size = 16;
         title.defaultTextFormat = format;
         title.setTextFormat(format);
         while(title.textWidth > 156 && int(format.size) > 11)
         {
            format.size = int(format.size) - 1;
            title.defaultTextFormat = format;
            title.setTextFormat(format);
         }
         var full:String = title.text;
         if(title.textWidth > 156)
         {
            cut = full;
            while(cut.length && title.textWidth > 156)
            {
               cut = cut.substr(0,cut.length - 1);
               title.text = cut + "…";
            }
         }
      }
      
      public static function petText(row:Object) : String
      {
         var manager:Object = getDefinitionByName("models.vo.module.ItemVoManager").getIns();
         var cfg:Object = manager.getConfigVoById(int(row.sell_subType),"Pet");
         var title:String = cfg && cfg.name ? String(cfg.name) : String(row.name);
         var result:String = title + "\n灵宠 · 购买后等级 1";
         if(cfg && cfg.hasOwnProperty("quality"))
         {
            result += "\n品质：" + cfg.quality;
         }
         result += "\n购买后可在灵宠界面查看与管理。";
         if(cfg && cfg.hasOwnProperty("describe") && cfg.describe && cfg.describe != "null")
         {
            result += "\n" + String(cfg.describe).replace(/<[^>]*>/g,"");
         }
         return result;
      }
      
      public static function decorate(body:Object, row:Object) : void
      {
         var tip:Sprite;
         var hide:Function;
         var over:Function;
         var out:Function;
         var removed:Function;
         var old:Object = states[body];
         if(old)
         {
            old.hide();
            body.removeEventListener("mouseOver",old.over);
            body.removeEventListener("mouseOut",old.out);
            body.removeEventListener("removedFromStage",old.removed);
            delete states[body];
         }
         if(row.sell_type != "pet")
         {
            return;
         }
         tip = null;
         hide = function():void
         {
            if(tip && tip.parent)
            {
               tip.parent.removeChild(tip);
            }
            tip = null;
         };
         over = function(e:Event):void
         {
            e.stopImmediatePropagation();
            if(tip || !body.stage)
            {
               return;
            }
            tip = new Sprite();
            tip.name = "__localMallPetTip";
            tip.mouseEnabled = false;
            tip.mouseChildren = false;
            var field:TextField = new TextField();
            field.defaultTextFormat = new TextFormat("Microsoft YaHei",15,16770750,false);
            field.width = 270;
            field.wordWrap = true;
            field.autoSize = "left";
            field.mouseEnabled = false;
            field.x = 12;
            field.y = 10;
            field.text = petText(row);
            tip.graphics.lineStyle(2,13936214);
            tip.graphics.beginFill(4204567,0.98);
            tip.graphics.drawRoundRect(0,0,294,field.height + 22,8,8);
            tip.graphics.endFill();
            tip.addChild(field);
            var p:Point = body.localToGlobal(new Point(body.width + 8,0));
            tip.x = Math.max(0,Math.min(p.x,body.stage.stageWidth - 294));
            tip.y = Math.max(0,Math.min(p.y,body.stage.stageHeight - tip.height));
            body.stage.addChild(tip);
         };
         out = function(e:MouseEvent):void
         {
            if(e.relatedObject && body.contains(e.relatedObject))
            {
               return;
            }
            hide();
         };
         removed = function(e:Event):void
         {
            hide();
         };
         states[body] = {
            "hide":hide,
            "over":over,
            "out":out,
            "removed":removed
         };
         body.addEventListener("mouseOver",over,false,10000);
         body.addEventListener("mouseOut",out,false,10000);
         body.addEventListener("removedFromStage",removed);
      }
   }
}

