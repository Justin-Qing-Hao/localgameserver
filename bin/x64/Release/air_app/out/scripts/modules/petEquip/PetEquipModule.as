package modules.petEquip
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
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

      public static function openSoul(target:Object) : void
      {
         if(pending || !target || !target.stage) return;
         closeSoul();
         soulTarget = target;
         sealMode = target is ItemVo;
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
         view.stage.addChild(soulPanel);
         soulCommand("list","");
      }

      private static function closeSoul() : void
      {
         if(soulPanel && soulPanel.parent) soulPanel.parent.removeChild(soulPanel);
         soulPanel = null;
         soulTarget = null;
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
         var b:Sprite = new Sprite();
         b.x = x;
         b.y = y;
         b.buttonMode = true;
         b.graphics.lineStyle(1,0xA25D22);
         b.graphics.beginFill(action == "select" && selection == key ? 0xFFAA35 : 0xFFDB87);
         b.graphics.drawRoundRect(0,0,w,34,12);
         b.graphics.endFill();
         soulPanel.addChild(b);
         soulText(x,y+5,w,27,label);
         b.addEventListener("click",function(e:MouseEvent):void
         {
            if(pending) return;
            if(action == "close")
            {
               closeSoul();
               return;
            }
            if(action == "select") selection = key;
            if(action == "prev") page--;
            if(action == "next") page++;
            if(action == "inherit")
            {
               soulButton(387,402,340,"确认消耗并继承等级","confirm",key);
               return;
            }
            if(action == "confirm") action = "inherit";
            soulCommand(action == "select" || action == "prev" || action == "next" ? "list" : action,key);
         });
      }

      private static function soulCommand(action:String,key:String) : void
      {
         var q:Object = {"action":action,"target":sealMode ? soulTarget.entityId : "","soul":selection,"source":key};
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
         s.graphics.clear();
         s.graphics.beginFill(0x241407,0.55);
         s.graphics.drawRect(0,0,940,590);
         s.graphics.endFill();
         s.graphics.lineStyle(3,0xBB733D);
         s.graphics.beginFill(0xFFEBCE);
         s.graphics.drawRoundRect(155,76,630,438,24);
         s.graphics.endFill();
         soulText(195,94,550,32,sealMode ? "封魂 · " + r.name : "炼魂台");
         soulButton(721,88,44,"×","close");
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
            soulButton(179,145+(i%6)*43,172,row.title,"select",row.key);
         }
         if(page>0) soulButton(179,408,78,"上一页","prev");
         if((page+1)*6<n) soulButton(273,408,78,"下一页","next");
         if(sealMode)
         {
            soulText(365,145,390,95,r.attached || "尚未封魂");
            soulText(365,246,390,100,current ? current.detail : "背包暂无同部位魂魄\n可通过丹熏山掉落或合成获得");
            if(current) soulButton(390,371,146,r.attached ? "替换魂魄" : "封魂","seal");
            if(r.attached) soulButton(561,371,146,"卸下魂魄","remove");
         }
         else if(current)
         {
            soulText(365,147,392,96,current.detail);
            soulText(365,244,392,92,current.pending || current.cost,0x98410C);
            if(current.pending)
            {
               soulButton(393,352,146,"保留原属性","keep");
               soulButton(561,352,146,"替换属性","accept");
            }
            else
            {
               if(current.canUp) soulButton(393,352,146,"炼魂","up");
               soulButton(561,352,146,"洗魂","wash");
               if(current.source) soulButton(387,402,340,"继魂 · 消耗 " + current.sourceTitle,"inherit",current.source);
            }
         }
         else soulText(205,242,530,106,"背包暂无魂魄，可通过丹熏山掉落或合成获得。\n已封魂的装备可在封魂页卸下魂魄。");
         soulText(180,462,580,40,r.message || (sealMode ? "仅可封入同部位魂魄，替换后原魂魄返回背包" : "选中背包中的魂魄进行培养"),0x974616);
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
         tabbar = getMcTabBar(["btn1","btn2","btn3","btn4","btn5"],mainPanel);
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

