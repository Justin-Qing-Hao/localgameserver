package localfix
{
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.display.Loader;
   import flash.utils.ByteArray;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   import flash.utils.getTimer;

   // 挂在主城工具栏上，跟随工具栏一起隐藏。自定义控件不参与原有按钮排序。
   public final class CustomUI extends Sprite
   {
      private static var current:CustomUI;
      private var host:DisplayObjectContainer;
      private var request:URLLoader;
      private var layout:Object;
      private var screen:String = "home";
      private var actions:Object = {};
      private var keys:Object;

      public static function bind(panel:DisplayObjectContainer) : void
      {
         if(current && current.parent == panel)
         {
            return;
         }
         if(current && current.parent)
         {
            current.parent.removeChild(current);
         }
         current = new CustomUI();
         current.attach(panel);
      }

      private function attach(panel:DisplayObjectContainer) : void
      {
         name = "localCustomUI";
         host = panel;
         mouseEnabled = false;
         addEventListener("addedToStage",start);
         addEventListener("removedFromStage",stop);
         panel.addChild(this);
      }

      private function start(e:Event) : void
      {
         keys = stage;
         keys.addEventListener("keyDown",keyDown,false,0,true);
         reload();
      }

      private function stop(e:Event) : void
      {
         if(keys)
         {
            keys.removeEventListener("keyDown",keyDown);
            keys = null;
         }
         request = null;
         clear();
         layout = null;
      }

      private function keyDown(e:KeyboardEvent) : void
      {
         if(e.keyCode == 119)
         {
            reload();
         }
         if(e.keyCode == 27 && screen != "home" && layout)
         {
            drawPage("home");
         }
      }

      // 仅在进入主城和按 F8 时读取。旧请求晚到时不得覆盖新布局。
      private function reload() : void
      {
         request = new URLLoader();
         request.addEventListener("complete",loaded);
         request.addEventListener("ioError",failed);
         request.addEventListener("securityError",failed);
         try
         {
            request.load(new URLRequest("http://127.0.0.1:8000/custom-ui.json?t=" + getTimer()));
         }
         catch(err:Error)
         {
            request = null;
         }
      }

      private function failed(e:Event) : void
      {
         if(e.currentTarget == request)
         {
            request = null;
         }
      }

      private function loaded(e:Event) : void
      {
         if(e.currentTarget != request || !stage)
         {
            return;
         }
         try
         {
            var raw:String = String(request.data);
            request = null;
            if(raw.length > 2097152)
            {
               return;
            }
            var doc:Object = JSON.parse(raw);
            if(doc.version != 1 || !(doc.pages is Array) || doc.pages.length > 20 || doc.pages.length < 1 || doc.pages[0].id != "home")
            {
               return;
            }
            layout = doc;
            drawPage("home");
         }
         catch(err:Error)
         {
            clear();
         }
      }

      private function clear() : void
      {
         removeEventListener("enterFrame",followToolbar);
         while(numChildren > 0)
         {
            removeChildAt(0);
         }
         actions = {};
         screen = "home";
      }

      // 原版折叠工具栏时将整个容器移到 y=-200。下半屏的自定义按钮也应隐藏。
      private function followToolbar(e:Event) : void
      {
         visible = !host.parent || host.parent.y > -90;
      }

      private function drawPage(id:String) : void
      {
         var page:Object = null;
         for each(var entry:Object in layout.pages)
         {
            if(entry.id == id)
            {
               page = entry;
               break;
            }
         }
         if(!page || !(page.items is Array) || page.items.length > 100)
         {
            return;
         }
         clear();
         if(layout.enabled !== true)
         {
            return;
         }
         screen = id;
         var origin:Point = host.globalToLocal(new Point(0,0));
         addEventListener("enterFrame",followToolbar);
         followToolbar(null);
         x = origin.x;
         y = origin.y + (host.parent ? host.parent.y : 0);
         if(id != "home")
         {
            var shade:Sprite = new Sprite();
            shade.graphics.beginFill(0x091421,0.58);
            shade.graphics.drawRect(0,0,940,590);
            shade.graphics.endFill();
            shade.addEventListener("click",closePage);
            addChild(shade);
         }
         for each(var item:Object in page.items)
         {
            if(item && item.visible === true)
            {
               addItem(item);
            }
         }
      }

      private function closePage(e:MouseEvent) : void
      {
         e.stopImmediatePropagation();
         drawPage("home");
      }

      private function color(value:String) : uint
      {
         return uint("0x" + value.substr(1,6));
      }

      // 编辑器把皮肤转成尺寸受限的 PNG，随布局携带，不访问外部素材地址。
      private function addSkin(box:Sprite, data:String) : void
      {
         if(data.indexOf("data:image/png;base64,") != 0 || data.length > 786432)
         {
            return;
         }
         try
         {
            var bytes:ByteArray = getDefinitionByName("com.wdcgame.utils.Base64").decodeToByteArray(data.substr(22));
            if(bytes.length < 33 || bytes.readUnsignedInt() != 0x89504E47 || bytes.readUnsignedInt() != 0x0D0A1A0A)
            {
               return;
            }
            bytes.position = 16;
            if(bytes.readUnsignedInt() > 940 || bytes.readUnsignedInt() > 590)
            {
               return;
            }
            bytes.position = 0;
            var bitmap:Loader = new Loader();
            bitmap.contentLoaderInfo.addEventListener("ioError",failed);
            bitmap.contentLoaderInfo.addEventListener("complete",skinReady);
            box.addChild(bitmap);
            bitmap.loadBytes(bytes);
         }
         catch(err:Error)
         {
            return;
         }
      }

      private function skinReady(e:Event) : void
      {
         var bitmap:Loader = e.currentTarget.loader as Loader;
         if(bitmap.parent && bitmap.parent.parent == this)
         {
            var item:Object = actions[bitmap.parent.name];
            bitmap.width = int(item.w);
            bitmap.height = int(item.h);
         }
      }

      private function addItem(item:Object) : void
      {
         var w:int = int(item.w);
         var h:int = int(item.h);
         if(w < 1 || w > 940 || h < 1 || h > 590 || int(item.x) < 0 || int(item.y) < 0 || int(item.x) + w > 940 || int(item.y) + h > 590)
         {
            return;
         }
         var box:Sprite = new Sprite();
         box.name = "widget" + numChildren;
         actions[box.name] = item;
         box.x = int(item.x);
         box.y = int(item.y);
         box.mouseChildren = false;
         box.mouseEnabled = item.type == "button";
         box.alpha = Math.max(0,Math.min(100,int(item.opacity))) / 100;
         if(item.type == "button" || item.type == "panel")
         {
            var radius:int = 2 * Math.max(0,Math.min(int(item.radius),w / 2,h / 2));
            if(item.border)
            {
               box.graphics.lineStyle(1,color(item.stroke));
            }
            box.graphics.beginFill(color(item.fill),item.skin ? 0 : 1);
            box.graphics.drawRoundRect(0,0,w,h,radius,radius);
            box.graphics.endFill();
            if(item.skin)
            {
               addSkin(box,String(item.skin));
            }
         }
         if(item.type == "button" || item.type == "text")
         {
            var field:TextField = new TextField();
            field.selectable = false;
            field.mouseEnabled = false;
            field.multiline = true;
            field.wordWrap = true;
            field.width = w;
            field.height = h;
            field.defaultTextFormat = new TextFormat("Microsoft YaHei",Math.max(10,Math.min(64,int(item.size))),color(item.color),item.bold,false,false,null,null,item.align);
            field.text = String(item.text).substr(0,300);
            field.y = Math.max(0,Math.floor((h - field.textHeight - 4) / 2));
            field.height = h - field.y;
            box.addChild(field);
         }
         if(box.mouseEnabled)
         {
            box.buttonMode = true;
            box.addEventListener("click",activate);
            box.addEventListener("rollOver",hover);
            box.addEventListener("rollOut",hover);
         }
         addChild(box);
      }

      private function hover(e:MouseEvent) : void
      {
         var box:Sprite = e.currentTarget as Sprite;
         if(actions[box.name])
         {
            box.alpha = int(actions[box.name].opacity) / 100 * (e.type == "rollOver" ? 0.82 : 1);
         }
      }

      // 只复用已开放的原版入口。配置只含布局与固定动作，模块仍走原有条件校验。
      private function activate(e:MouseEvent) : void
      {
         e.stopImmediatePropagation();
         var item:Object = actions[e.currentTarget.name];
         if(!item)
         {
            return;
         }
         var action:String = String(item.action);
         if(action == "page")
         {
            drawPage(String(item.target));
         }
         else if(action == "close")
         {
            drawPage("home");
         }
         else if(["mall","backpack","skill","heartMedical","refine","magicWeapon","petHorse","task","wing","systemSet"].indexOf(action) >= 0)
         {
            drawPage("home");
            getDefinitionByName("modules.utils.Unify").openModule(action);
         }
      }
   }
}
