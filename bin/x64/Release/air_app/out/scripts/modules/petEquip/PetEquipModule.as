package modules.petEquip
{
   import flash.display.MovieClip;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.SimpleButton;
   import modules.utils.CreateComponent;
   import com.ywxgame.models.manager.PetHorseManager;
   import flash.display.Sprite;
   import flash.display.Loader;
   import flash.net.URLRequest;
   import flash.events.Event;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.net.AssetManager;
   import models.vo.module.ItemVoManager;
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
      private static var material:ApplicationDomain;
      private static var returnView:Object;
      private static var returnGear:Object;

      private static function skin(id:String,frame:int=1) : MovieClip
      {
         if(!material) material=AssetManager.getIns().getAssetByName("material").loaderInfo.applicationDomain;
         var C:Class=material.getDefinition(id) as Class;
         var mc:MovieClip=new C();
         mc.gotoAndStop(frame);
         return mc;
      }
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

      public static function openSoul(target:Object,focus:String="",gear:Object=null) : void
      {
         if(!target || !target.stage) return;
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
               if(target.stage && target==soulTarget && !sealMode) openSoul(target,focus,gear);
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
         returnView=gear ? target : null;
         returnGear=gear;
         selection=focus;
         worn=true;
         soulPanel.graphics.beginFill(0,0.22);
         soulPanel.graphics.drawRect(0,0,940,590);
         soulPanel.graphics.endFill();
         target.stage.addChild(soulPanel);
         soulCommand("list","");
      }

      public static function showSeal(view:Object, item:Object) : void
      {
         if(!item || !view.stage) return;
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
         returnView=null;
         returnGear=null;
         pending=false;
         soulPanel = null;
         soulTarget = null;
         host = null;
         last = null; donor=""; confirmAction=""; includeLevel=true;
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

      private static var worn:Boolean;
      private static var donor:String;
      private static var confirmAction:String;
      private static var includeLevel:Boolean = true;
      private static var icons:Object = {};

      private static function bindButton(b:Object,action:String,key:String="") : void
      {
         if(b is Sprite) { b.buttonMode = true; b.mouseChildren = false; }
         b.addEventListener("click",function(e:MouseEvent):void
         {
            e.stopPropagation();
            if(pending && action!="close") return;
            if(action=="close")
            {
               if(returnView && returnView.stage && returnView.sealing) showSeal(returnView,returnGear);
               else closeSoul();
               return;
            }
            if(action=="upgrade")
            {
               openSoul(host,key,soulTarget);
               return;
            }
            var token:String = action+"|"+key;
            var confirmed:Boolean = confirmAction==token;
            confirmAction = "";
            if(action=="tab") { tab=int(key); donor=""; }
            else if(action=="bag") { worn=key=="1"; page=0; }
            else if(action=="page") page=int(key);
            else if(action=="dropSource") donor="";
            else if(action=="toggle") includeLevel=!includeLevel;
            else if(action=="select")
            {
               var row:Object = findRow(key);
               var chosen:Object = findRow(selection);
               if(tab==2 && chosen && !row.worn && row.part==chosen.part && row.level>chosen.level)
                  donor=key;
               else { selection=key; donor=""; }
            }
            else if(action=="clear") { selection=""; donor=""; }
            else if(action=="help") confirmAction="help";
            else if(action!="cancel")
            {
               if(action=="seal") selection=key;
               if(!confirmed && (action=="inherit" || action=="all" || action=="advanced" || action=="single" || (action=="seal" && last.attached)))
                  confirmAction=token;
               else { soulCommand(action,key); return; }
            }
            drawSouls(last);
         });
      }

      private static function findRow(key:String) : Object
      {
         if(key) for each(var row:Object in last.rows) if(row.key==key) return row;
         return null;
      }

      private static function tile(x:int,y:int,id:int,action:String="",key:String="",selected:Boolean=false) : Sprite
      {
         var box:Sprite = new Sprite();
         box.x=x; box.y=y;
         soulPanel.addChild(box);
         var frame:int=id ? ItemVoManager.getIns().getPropQuality(id)+2 : 1;
         var bg:MovieClip=skin("min_body",frame);
         bg.x=bg.y=-1;
         box.addChild(bg);
         if(selected)
         {
            var border:Sprite=new Sprite();
            border.graphics.lineStyle(2,0xFF7900);
            border.graphics.drawRoundRect(1,1,56,56,5);
            box.addChild(border);
         }
         if(id)
         {
            if(icons[id]) picture(box,icons[id]);
            else
            {
               var loader:Loader=new Loader();
               loader.contentLoaderInfo.addEventListener("complete",function(e:Event):void
               {
                  icons[id]=Bitmap(loader.content).bitmapData;
                  picture(box,icons[id]);
               });
               loader.contentLoaderInfo.addEventListener("ioError",function(e:Event):void {});
               loader.load(new URLRequest(AssetsURL.getIconUrl("prop/"+id+".png")));
            }
         }
         if(action) bindButton(box,action,key);
         return box;
      }

      private static function picture(box:Sprite,data:BitmapData) : void
      {
         var img:Bitmap=new Bitmap(data);
         img.x=int((58-img.width)/2); img.y=int((58-img.height)/2);
         box.addChild(img);
      }

      private static function pages(count:int,x:int,y:int) : void
      {
         var start:int=Math.max(0,Math.min(page-2,count-5));
         var end:int=Math.min(count,start+5);
         for(var j:int=start;j<end;j++)
         {
            var cx:int=x+35*(j-start)-(end-start-1)*17;
            var dot:MovieClip=skin("button_num_bg",j==page ? 3 : 1);
            dot.x=cx-15; dot.y=y-15;
            soulPanel.addChild(dot);
            if(j<9) dot.addChild(skin("button_num_icon",j+1));
            else soulText(cx-16,y-12,32,24,String(j+1));
            bindButton(dot,"page",String(j));
         }
      }

      private static function grid() : void
      {
         var items:Array=[];
         for each(var row:Object in last.rows) if(!row.worn) items.push(row);
         var size:int=sealMode ? 15 : 18;
         var count:int=Math.max(sealMode ? 3 : 1,Math.ceil(items.length/size));
         page=Math.min(page,count-1);
         for(var i:int=0;i<size;i++)
         {
            var cell:Object=items[page*size+i];
            var x:int=(sealMode ? 537 : 621)+(i%3)*(sealMode ? 64 : 68);
            var y:int=(sealMode ? 145 : 123)+int(i/3)*(sealMode ? 65 : 68);
            tile(x,y,cell ? cell.item.id : 0,cell ? (sealMode ? "seal" : "select") : "",cell ? cell.key : "",
               cell && (selection==cell.key || donor==cell.key));
         }
         if(sealMode || count>1) pages(count,sealMode ? 630 : 718,sealMode ? 486 : 537);
      }

      private static function petList() : void
      {
         var count:int=Math.max(1,Math.ceil(last.pets.length/2));
         page=Math.min(page,count-1);
         for(var j:int=0;j<2;j++)
         {
            var pet:Object=last.pets[page*2+j];
            if(!pet) break;
            var panel:MovieClip=clip("bagPetItem");
            panel.x=621; panel.y=114+202*j;
            if(pet.id) CreateComponent.getPetHead(panel.head,pet.id,pet.sex || 1);
            soulText(685,panel.y+10,112,25,pet.name);
            for(var i:int=0;i<4;i++)
            {
               var row:Object=findRow(pet.slots[i]);
               tile(655+71*(i%2),panel.y+54+71*int(i/2),row ? row.item.id : 0,row ? "select" : "",row ? row.key : "",row && selection==row.key);
            }
         }
         pages(count,718,533);
      }

      private static function values(row:Object,x:int,y:int,w:int,level:int,preview:Boolean=false) : void
      {
         var i:int=0;
         for each(var a:Object in row.attrs)
         {
            var add:int=a.add*level;
            var t:TextField=soulText(x,y+22*i++,w,24,"");
            t.htmlText=a.name+": "+a.value+(add>0 ? (preview ? " <font color='#E33708'>+"+add+"</font>" : "+("+add+")") : "");
         }
      }

      private static function sealView() : void
      {
         var bg:MovieClip=host.getMovieClip("soulPanel");
         stopFrames(bg);
         bg.x=202; bg.y=110;
         soulPanel.addChild(bg);
         grid();
         var row:Object=last.attached;
         tile(340,186,row ? row.item.id : 0,row ? "remove" : "");
         soulText(270,338,200,28,"属性：");
         if(row)
         {
            if(row.next)
            {
               var arrow:MovieClip=skin("btn_upgrade_arrow");
               arrow.x=375; arrow.y=221;
               soulPanel.addChild(arrow);
               bindButton(arrow,"upgrade",row.key);
            }
            values(row,235,377,267,row.level);
            soulText(238,453,265,26,"战斗力："+row.power,0xDC5400);
         }
         else soulText(227,384,280,40,"点击右侧魂魄进行封印");
         soulText(220,511,292,24,last.hint);
      }

      private static function furnace(row:Object) : void
      {
         var pane:MovieClip=clip(tab==0 ? "strongPanel" : "washPanel");
         var has:Boolean=row!=null;
         if(tab==0)
         {
            pane.btn_cancel.visible=false;
            pane.btn_submit.visible=pane.btn_submit_1.visible=Boolean(has && row.next);
            bindButton(pane.btn_submit,"up");
            bindButton(pane.btn_submit_1,"all");
         }
         else
         {
            pane.btn_submit.visible=pane.btnMoneyWash.visible=has;
            pane.btn_bl.visible=pane.btn_th.visible=Boolean(has && row.pending);
            pane.arrowBg.visible=Boolean(has && row.pending);
            bindButton(pane.btn_submit,"wash"); bindButton(pane.btnMoneyWash,"advanced");
            bindButton(pane.btn_bl,"keep"); bindButton(pane.btn_th,"accept");
            soulText(100,73,490,32,"未选择替换或保留，继续洗炼时默认保留原属性。");
         }
         tile(342,240,has ? row.item.id : 0,has ? "clear" : "");
         if(!has) { soulText(157,191,420,29,"请从右侧选择魂魄"); return; }
         if(tab==1 || row.next)
         {
            var have:int=tab==0 ? row.have : row.washHave;
            var need:int=tab==0 ? row.need : row.washNeed;
            tile(342,132,tab==0 ? row.stone : row.washId);
            soulText(334,168,74,23,have+"/"+need,have>=need ? 0x47FF37 : 0xFF4422);
         }
         if(tab==0)
         {
            soulText(145,290,149,25,row.current);
            values(row,132,320,173,row.level,true);
            soulText(451,290,149,25,row.next || "已满级");
            if(row.next) values(row,439,320,173,row.level+1,true);
            soulText(115,419,498,28,row.next ? "需消耗总强化道具："+row.need+"，需消耗灵魂："+row.money : "已达到强化上限");
         }
         else
         {
            if(row.pending)
            {
               soulText(138,371,149,25,"原属性");
               soulText(442,371,149,25,"洗炼后");
            }
            else soulText(245,355,230,25,"属性波动范围");
            var i:int=0;
            for each(var a:Object in row.attrs)
            {
               var y:int=(row.pending ? 400 : 382)+i++*22;
               soulText(row.pending ? 128 : 249,y,198,24,a.name+": "+a.value+"（"+a.min+"~"+a.max+"）");
               if(row.pending) soulText(438,y,153,24,a.name+": "+(a.preview!=null ? a.preview : a.value),0xB84000);
               var C:Class=assets.getDefinition("washOne") as Class;
               var one:SimpleButton=new C();
               one.x=row.pending ? 316 : 440; one.y=y+2;
               soulPanel.addChild(one);
               bindButton(one,"single",a.key);
            }
         }
      }

      private static function inheritance(row:Object) : void
      {
         var pane:MovieClip=clip("extendPanel");
         var source:Object=findRow(donor);
         pane.btn_gx2.visible=false;
         pane.btn_gx1.gotoAndStop(includeLevel ? 4 : 1);
         bindButton(pane.btn_gx1,"toggle");
         pane.btn_submit.visible=Boolean(row && source && includeLevel);
         bindButton(pane.btn_submit,"inherit",donor);
         if(!row) { soulText(123,305,467,30,"先选择要保留的魂魄"); return; }
         tile(179,141,row.item.id,"clear");
         tile(476,141,row.item.id);
         soulText(120,111,178,25,row.name+row.level);
         soulText(416,111,178,25,row.name+(source && includeLevel ? source.level : 0));
         values(row,120,231,177,row.level);
         values(row,414,231,177,source && includeLevel ? source.level : 0);
         soulText(110,307,487,28,"请选择背包中同部位、强化等级更高的魂魄");
         tile(326,374,source ? source.item.id : 0,source ? "dropSource" : "");
         soulText(254,435,339,26,"继承原魂魄强化等级，消耗灵魂："+row.inherit);
         soulText(152,526,414,26,"继承后，继承栏内的魂魄将消失",0xDB4800);
      }

      private static function dialog() : void
      {
         var args:Array=confirmAction.split("|");
         var op:String=args[0];
         var msg:String="点击右侧魂魄放入，点击中央魂魄取下。继魂先选保留的魂魄，再选背包中的高等级魂魄。";
         if(op=="inherit") msg="确认消耗 "+findRow(donor).name+" +"+findRow(donor).level+" 和 "+findRow(selection).inherit+" 灵魂？继承栏内的魂魄将消失。";
         if(op=="seal") msg="是否替换当前魂魄？原魂魄将放回背包。";
         if(op=="advanced" || op=="single") msg="消耗灵宠装备洗炼石 × "+last[op]+" 进行洗魂？";
         if(op=="all") msg="连续强化至材料不足或满级，灵纹妖玉不足时会消耗万能强化石。确定继续？";
         var mask:Sprite=new Sprite();
         mask.graphics.beginFill(0,0.28); mask.graphics.drawRect(0,0,940,590);
         mask.graphics.beginFill(0xFFDEB0); mask.graphics.lineStyle(2,0xA4642C);
         mask.graphics.drawRoundRect(280,217,380,154,16); mask.graphics.endFill();
         soulPanel.addChild(mask);
         soulText(300,237,340,76,msg);
         if(op!="help") soulButton(340,324,100,"确定",op,args[1]);
         soulButton(op=="help" ? 418 : 500,324,100,op=="help" ? "知道了" : "取消","cancel");
      }

      private static function drawSouls(r:Object) : void
      {
         var s:Sprite=soulPanel;
         if(!s || !s.stage) return;
         while(s.numChildren) s.removeChildAt(0);
         last=r;
         if(sealMode) sealView();
         else
         {
            var frame:MovieClip=clip("mainPanel");
            frame.bg.gotoAndStop(tab==2 ? 2 : 1);
            bindButton(frame.btn_close,"close");
            bindButton(frame.btn_help,"help");
            var list:MovieClip=clip("bagPanel");
            list.btn1.gotoAndStop(worn ? 3 : 1);
            list.btn2.gotoAndStop(worn ? 1 : 3);
            bindButton(list.btn1,"bag","1");
            bindButton(list.btn2,"bag","0");
            for(var i:int=0;i<3;i++)
            {
               var t:MovieClip=clip("leftBtn");
               t.x=60; t.y=136+76*i;
               t.gotoAndStop(tab==i ? 3 : 1);
               t.label.gotoAndStop(i+1);
               bindButton(t,"tab",String(i));
            }
            if(worn) petList(); else grid();
            var row:Object=findRow(selection);
            if(tab==2) inheritance(row); else furnace(row);
         }
         if(confirmAction) dialog();
      }

      private static function soulCommand(action:String,key:String) : void
      {
         var q:Object = {"action":action,"target":sealMode ? soulTarget.entityId : "","soul":selection,"source":key};
         var owner:Sprite = soulPanel;
         pending = true;
         var request:RequestVO = new RequestVO("scene.petHandler.soul",q,null,function(r:Object):void
         {
            if(owner==soulPanel) pending = false;
            if(!r || r.code != 200)
            {
               if(owner != soulPanel) return;
               if(action == "list") closeSoul();
               else drawSouls(last);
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
            if(r.pet)
            {
               PetHorseManager.getIns().updateItem(r);
               ApplicationFacade.getInstance().sendNotification("PET_UPDATE");
            }
            for each(var entry:Object in r.rows)
            {
               var existing:Object=bag.getItemByEntityId(entry.key,false);
               if(existing) existing.buildFromObject(entry.item);
            }
            if(owner != soulPanel) return;
            donor="";
            if(!sealMode && action=="list")
            {
               worn=false;
               for each(var initial:Object in r.rows) if(initial.worn) { worn=true; break; }
               if(selection)
               {
                  for(var k:int=0;k<r.pets.length;k++)
                     if(r.pets[k].slots.indexOf(selection)>=0) page=int(k/2);
               }
            }
            if(r.equip && returnGear && returnGear.entityId==r.equip.entityId)
            {
               returnGear.buildFromObject(r.equip);
               ApplicationFacade.getInstance().sendNotification("UPDATE_ITEM_DATA",returnGear);
            }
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

