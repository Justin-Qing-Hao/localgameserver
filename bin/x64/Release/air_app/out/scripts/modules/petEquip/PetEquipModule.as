package modules.petEquip
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.display.Loader;
   import flash.net.URLRequest;
   import flash.events.Event;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import com.wdcgame.net.AssetsURL;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.events.MouseEvent;
   import models.vo.RequestVO;
   import com.wdcgame.frame.ApplicationFacade;
   import com.ywxgame.models.manager.BagModelManager;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class PetEquipModule extends BasicModule
   {
      

      private static var soulPanel:Sprite;
      private static var soulTarget:Object;
      private static var sealMode:Boolean;
      private static var pending:Boolean;
      private static var selection:String;
      private static var page:int;

      private static var library:Loader;
      private static var assets:ApplicationDomain;
      private static var tab:int;
      private static var last:Object;
      private static var host:Object;
      public function get sealing() : Boolean { return tabbar.tabbarIndex == 4; }
      public static function hideSeal() : void { if(sealMode) closeSoul(); }

      private static function stopFrames(mc:MovieClip) : void
      {
         mc.gotoAndStop(1);
         for(var i:int = 0;i < mc.numChildren;i++)
         {
            var child:MovieClip = mc.getChildAt(i) as MovieClip;
            if(child) stopFrames(child);
         }
      }

      private static function clip(id:String) : MovieClip
      {
         var C:Class = assets.getDefinition(id) as Class;
         var mc:MovieClip = new C();
         stopFrames(mc);
         soulPanel.addChild(mc);
         return mc;
      }

      public static function openSoul(target:Object) : void
      {
         if(pending || !target || !target.stage) return;
         closeSoul();
         soulTarget = target;
         sealMode = false;
         tab = 0;
         if(!assets)
         {
            if(library) return;
            library = new Loader();
            library.contentLoaderInfo.addEventListener("complete",function(e:Event):void
            {
               assets = library.contentLoaderInfo.applicationDomain;
               if(target.stage) openSoul(target);
            });
            library.contentLoaderInfo.addEventListener("ioError",function(e:Event):void
            {
               library = null;
               target.alert(0,"炼魂台资源加载失败");
            });
            library.load(new URLRequest(AssetsURL.PATH+"assets/module/petSoul_20260817_1.swf"),new LoaderContext(false,new ApplicationDomain(null)));
            return;
         }
         selection = "";
         page = 0;
         soulPanel = new Sprite();
         target.stage.addChild(soulPanel);
         soulCommand("list","");
      }

      public static function showSeal(view:Object, item:Object) : void
      {
         if(pending || !item || !view.stage) return;
         closeSoul();
         soulTarget = item;
         sealMode = true;
         selection = "";
         page = 0;
         soulPanel = new Sprite();
         host = view;
         view.addChild(soulPanel);
         soulCommand("list","");
      }

      private static function closeSoul() : void
      {
         if(soulPanel && soulPanel.parent) soulPanel.parent.removeChild(soulPanel);
         soulPanel = null;
         soulTarget = null;
         host = null;
         last = null;
      }

      private static function soulText(x:int,y:int,w:int,h:int,label:String,color:uint = 0x552711) : TextField
      {
         var t:TextField = new TextField();
         t.defaultTextFormat = new TextFormat("Microsoft YaHei",16,color,true,null,null,null,null,"center");
         t.x = x;
         t.y = y;
         t.width = w;
         t.height = h;
         t.selectable = false;
         t.mouseEnabled = false;
         t.multiline = true;
         t.wordWrap = true;
         t.text = label;
         soulPanel.addChild(t);
         return t;
      }

      private static function soulButton(x:int,y:int,w:int,label:String,action:String,key:String = "") : void
      {
         var b:TextField = soulText(x,y,w,28,label,action == "select" && selection == key ? 0xC64000 : 0x593209);
         b.mouseEnabled = true;
         b.htmlText = "<u>"+label+"</u>";
         bindButton(b,action,key);
      }

      private static function bindButton(b:Object,action:String,key:String="") : void
      {
         b.addEventListener("click",function(e:MouseEvent):void
         {
            if(pending) return;
            if(action == "close")
            {
               closeSoul();
               return;
            }
            if(action == "select") selection = key;
            if(action == "tab")
            {
               tab = int(key);
               drawSouls(last);
               return;
            }
            if(action == "prev") page--;
            if(action == "next") page++;
            if(action == "inherit")
            {
               e.currentTarget.visible = false;
               soulButton(176,490,364,"确认消耗并继承等级","confirm",key);
               return;
            }
            if(action == "confirm") action = "inherit";
            soulCommand(action == "select" || action == "prev" || action == "next" ? "list" : action,key);
         });
      }

      private static function soulCommand(action:String,key:String) : void
      {
         var q:Object = {"action":action,"target":sealMode ? soulTarget.entityId : "","soul":selection,"source":key};
         var owner:Sprite = soulPanel;
         pending = true;
         var request:RequestVO = new RequestVO("scene.petHandler.soul",q,null,function(r:Object):void
         {
            pending = false;
            if(!r || r.code != 200)
            {
               if(action == "list") closeSoul();
               return;
            }
            if(r.consume && r.consume.length) ApplicationFacade.getInstance().sendNotification("CMD_CONSUME_ITEM",r);
            var bag:Object = BagModelManager.getIns().equips;
            if(r.removed && bag.getItemByEntityId(r.removed,false)) bag.removeItemByEntityId(r.removed);
            if(r.returned && !bag.getItemByEntityId(r.returned.entityId,false))
            {
               var restored:ItemVo = new ItemVo();
               restored.buildFromObject(r.returned);
               bag.addItem(restored);
            }
            if(owner != soulPanel) return;
            if(r.equip && sealMode)
            {
               soulTarget.buildFromObject(r.equip);
               ApplicationFacade.getInstance().sendNotification("UPDATE_ITEM_DATA",soulTarget);
            }
            if(action != "list") ApplicationFacade.getInstance().sendNotification("UPDATE_ITEM");
            drawSouls(r);
         });
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",request);
      }

      private static function drawSouls(r:Object) : void
      {
         var s:Sprite = soulPanel;
         if(!s || !s.stage) return;
         while(s.numChildren) s.removeChildAt(0);
         last = r;
         var frame:MovieClip;
         var pane:MovieClip;
         var iTab:int;
         if(sealMode)
         {
            var seal:MovieClip = host.getMovieClip("soulPanel");
            stopFrames(seal);
            seal.x = 202;
            seal.y = 110;
            s.addChild(seal);
         }
         else
         {
            frame = clip("mainPanel");
            frame.bg.gotoAndStop(tab == 2 ? 2 : 1);
            bindButton(frame.btn_close,"close");
            frame.btn_help.visible = false;
            var list:MovieClip = clip("bagPanel");
            list.btn1.visible = list.btn2.visible = false;
            for(iTab=0;iTab<3;iTab++)
            {
               var t:MovieClip = clip("leftBtn");
               t.x = 66;
               t.y = 136+80*iTab;
               t.gotoAndStop(tab == iTab ? 2 : 1);
               t.label.gotoAndStop(iTab+1);
               t.buttonMode = true;
               bindButton(t,"tab",String(iTab));
            }
            pane = clip(["strongPanel","washPanel","extendPanel"][tab]);
            for each(var name:String in ["btn_cancel","btn_submit_1","btnMoneyWash","btn_gx1","btn_gx2"])
            {
               if(pane[name]) pane[name].visible = false;
            }
            soulText(590,83,210,30,"魂魄背包");
         }
         var rows:Array = r.rows;
         var n:int = rows.length;
         var row:Object;
         var current:Object;
         var i:int;
         page = Math.max(0,Math.min(page,Math.ceil(n/6)-1));
         for each(row in rows)
         {
            if(row.key == selection) current = row;
            var item:Object = BagModelManager.getIns().equips.getItemByEntityId(row.key,false);
            if(item) item.buildFromObject(row.item);
         }
         if(!current && n) current = rows[page*6];
         selection = current ? current.key : "";
         for(i=page*6;i<Math.min(n,page*6+6);i++)
         {
            row = rows[i];
            soulButton(sealMode ? 548 : 595,150+(i%6)*43,172,row.title,"select",row.key);
         }
         if(page>0) soulButton(sealMode ? 540 : 590,423,78,"上一页","prev");
         if((page+1)*6<n) soulButton(sealMode ? 628 : 676,423,78,"下一页","next");
         if(sealMode)
         {
            soulText(225,152,286,98,r.attached || "尚未封魂");
            soulText(225,279,286,100,current ? current.detail : "暂无同部位魂魄");
            if(current) soulButton(234,401,118,r.attached ? "替换魂魄" : "封魂","seal");
            if(r.attached) soulButton(365,401,118,"卸下魂魄","remove");
            soulText(239,480,460,44,r.message || "仅可封入同部位魂魄");
         }
         else
         {
            pane.btn_submit.visible = Boolean(current);
            if(tab == 1) pane.btn_bl.visible = pane.btn_th.visible = Boolean(current && current.pending);
            if(!current)
            {
               soulText(165,214,380,96,"暂无魂魄，可通过丹熏山或合成获得");
               return;
            }
            soulText(161,140,390,90,current.detail);
            soulText(163,321,386,98,current.pending || current.cost);
            if(tab == 0)
            {
               pane.btn_submit.visible = current.canUp;
               bindButton(pane.btn_submit,"up");
            }
            if(tab == 1)
            {
               pane.btn_submit.visible = !current.pending;
               bindButton(pane.btn_submit,"wash");
               bindButton(pane.btn_bl,"keep");
               bindButton(pane.btn_th,"accept");
            }
            if(tab == 2)
            {
               pane.btn_submit.visible = Boolean(current.source);
               soulText(170,422,375,50,current.source ? "继承将消耗 "+current.sourceTitle : "暂无同系列更高等级魂魄");
               if(current.source) bindButton(pane.btn_submit,"inherit",current.source);
            }
            if(r.message) soulText(592,466,200,48,r.message);
         }
      }

      private var tabbar:McTabBar;
      
      private var leftTabbar:McTabBar;
      
      public var itemVos:Array;
      
      public function PetEquipModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
      }
      
      public function initTabbar() : void
      {
         var tabs:Array = ["btn1","btn2","btn3","btn4"];
         if(mainPanel.btn5) tabs.push("btn5");
         tabbar = getMcTabBar(tabs,mainPanel);
         tabbar.tabbarIndex = 0;
      }
      
      public function initLeftTabbar(param1:Array, param2:ItemVo) : void
      {
         var _loc8_:int = 0;
         var _loc7_:ItemVo = null;
         var _loc5_:MovieClip = null;
         itemVos = param1;
         var _loc4_:Array = [];
         var _loc6_:Array = ["armet","glove","armour","caliga"];
         var _loc3_:int = 0;
         _loc8_ = 0;
         while(_loc8_ < itemVos.length)
         {
            _loc7_ = itemVos[_loc8_];
            _loc5_ = this.addMovieClip("leftBtn");
            _loc5_.label.gotoAndStop(_loc6_.indexOf(_loc7_.part) + 1);
            _loc4_.push(_loc5_);
            if(_loc7_.entityId == param2.entityId)
            {
               _loc3_ = _loc8_;
            }
            _loc8_++;
         }
         Unify.displayRank(_loc4_,1,1,1,168,129);
         leftTabbar = getMcTabBar(_loc4_,mainPanel);
         leftTabbar.tabbarIndex = _loc3_;
      }
      
      public function updateItemVo(param1:ItemVo) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         if(!itemVos)
         {
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < itemVos.length)
         {
            _loc2_ = itemVos[_loc3_];
            if(_loc2_.entityId == param1.entityId)
            {
               itemVos[_loc3_] = param1;
            }
            _loc3_++;
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:ItemVo = null;
         if(param1.currentTarget == tabbar)
         {
            this.newDispatchEvent("change",tabbar.tabbarIndex);
         }
         else
         {
            _loc2_ = itemVos[leftTabbar.tabbarIndex];
            this.newDispatchEvent("update",_loc2_);
         }
      }
      
      override public function dispose() : void
      {
         tabbar.dispose();
         tabbar = null;
         super.dispose();
      }
   }
}

