package localfix
{
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.net.AssetManager;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import flash.system.ApplicationDomain;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   import modules.utils.IconLoad;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;

   // 复用原模块的打开、关闭和返回流程。两个版本的 mainPanel 分属不同的资源域。
   public class YuxuPanel extends Sprite
   {
      private var host:Sprite;
      private var previous:MovieClip;
      private var key:String;
      private var domain:ApplicationDomain;
      private var hidden:Array = [];
      private var panel:MovieClip;
      private var page:Sprite = new Sprite();
      private var items:Sprite = new Sprite();
      private var state:Object;
      private var bag:MovieClip;
      private var recipes:Sprite;
      private var details:Sprite;
      private var helpText:Sprite;

      public static function open(owner:Sprite, oldPanel:MovieClip, asset:String) : void
      {
         if(owner.getChildByName("yuxuPanel")) return;
         var view:YuxuPanel = new YuxuPanel(owner,oldPanel,asset);
         var url:String = ResourceManager.getIns().getAssetURLByName(asset);
         AssetManager.getIns().loadAsset(url,"swf",view.loaded,null,0,0,null,view.failed);
      }

      public function YuxuPanel(owner:Sprite, oldPanel:MovieClip, asset:String)
      {
         super();
         name = "yuxuPanel";
         host = owner;
         previous = oldPanel;
         key = asset;
         host.addChild(this);
         addEventListener("removedFromStage",removed);
      }

      private function removed(e:Event) : void
      {
         if(e.target == this) restore();
      }

      private function restore() : void
      {
         removeEventListener("removedFromStage",removed);
         for each(var d:DisplayObject in hidden) d.visible = true;
         hidden = [];
         if(parent) parent.removeChild(this);
         host = null;
      }

      private function failed(... args) : void
      {
         if(!host) return;
         restore();
         CreateComponent.createAutoWarnBar("界面资源加载失败，请检查更新包");
      }

      private function loaded(... args) : void
      {
         if(!host) return;
         try
         {
            var data:Object = {};
            if(key == "refineEquip")
            {
               data.spirit = Unify.spirit;
               data.help = Unify.tip(1295);
               data.rows = [];
               data.equipment = ItemVoManager.getIns().getConfigJsonByName("Equipment");
               data.resources = ItemVoManager.getIns().getConfigJsonByName("Resource");
               data.materials = [];
               var role:int = Unify.u1.charId % 10;
               for(var i:int = 0; i < 3; ++i)
               {
                  var row:Object = Unify.vo(6001 + (role - 1) * 3 + i,"Compose");
                  if(row) data.rows.push(row);
               }
               for each(var id:int in [101005001,101005301,101005302,101005303,101002028,101003028,101004028,101006082,101006083,101006084])
               {
                  var prop:Object = Unify.vo(id,"Prop");
                  if(prop) data.materials.push({id:id,title:prop.name,resourceId:prop.resourceId,count:Unify.getItemNumById(id)});
               }
            }
            display(args[0].loaderInfo.applicationDomain,data);
         }
         catch(error:Error)
         {
            failed();
         }
      }

      public function display(assets:ApplicationDomain, data:Object) : void
      {
         domain = assets;
         state = data;
         panel = clip("mainPanel");
         addChild(panel);
         addChild(page);
         panel.btn_close.addEventListener("click",closeModule);
         if(key == "createTeam2")
         {
            panel.createTeam.addEventListener("click",back);
            var door:MovieClip = clip("teamDoor");
            door.teamPanel.visible = false;
            door.teamNumPanel.visible = false;
            door.mouseChildren = false;
            door.mouseEnabled = false;
            page.addChild(door);
            var picture:Class = domain.getDefinition("passOpen") as Class;
            var notice:Bitmap = new Bitmap(new picture());
            notice.x = 380;
            notice.y = 260;
            page.addChild(notice);
         }
         else
         {
            panel.refine.addEventListener("click",back);
            panel.btn_help.addEventListener("click",showHelp);
            panel.container.visible = false;
         }
         var count:int = key == "createTeam2" ? 2 : 5;
         for(var i:int = 1; i <= count; ++i) link(panel["btn"+i],change);
         selectTab(1);
         // 新界面就绪后再隐藏旧视图。切回时只还原打开前可见的子视图。
         for(i = 0; i < host.numChildren; ++i)
         {
            var child:DisplayObject = host.getChildAt(i);
            if(child != this && child.visible)
            {
               hidden.push(child);
               child.visible = false;
            }
         }
         host.addChild(this);
      }

      private function closeModule(e:MouseEvent) : void
      {
         e.stopPropagation();
         restore();
         previous.btn_close.dispatchEvent(new MouseEvent("click"));
      }

      private function back(e:MouseEvent) : void
      {
         e.stopPropagation();
         restore();
      }

      private function clip(id:String) : MovieClip
      {
         var type:Class = domain.getDefinition(id) as Class;
         var mc:MovieClip = new type();
         mc.stop();
         return mc;
      }

      private function link(mc:MovieClip, callback:Function) : void
      {
         mc.stop();
         mc.buttonMode = true;
         mc.mouseChildren = false;
         mc.addEventListener("click",callback);
      }

      private function change(e:MouseEvent) : void
      {
         selectTab(int(e.currentTarget.name.substr(3)));
      }

      private function selectTab(index:int) : void
      {
         var count:int = key == "createTeam2" ? 2 : 5;
         for(var i:int = 1; i <= count; ++i) panel["btn"+i].gotoAndStop(index == i ? 3 : 1);
         if(key == "createTeam2") return;
         page.removeChildren();
         items.removeChildren();
         var id:String = ["","strongPanel","makePanel","washPanel","inheritPanel","inlayPanel"][index];
         var content:MovieClip = clip(id);
         content.name = id;
         page.addChild(content);
         // 当前配置没有灵装交易协议，禁用所有消耗操作，避免误调用普通锻造。
         content.mouseChildren = false;
         content.mouseEnabled = false;
         for(i = 0; i < content.numChildren; ++i)
         {
            var child:DisplayObject = content.getChildAt(i);
            if(child is SimpleButton) child.filters = [new ColorMatrixFilter([0.3,0.59,0.11,0,0,0.3,0.59,0.11,0,0,0.3,0.59,0.11,0,0,0,0,0,1,0])];
            if(child is MovieClip) MovieClip(child).stop();
         }
         if(index == 2)
         {
            makeList(content);
            return;
         }
         if(index == 1)
         {
            content.btn_gx.visible = false;
            label(page,"灵装预览",161,83,100);
            label(page,"1",322,439,54);
            slot(page,321,105,"装备");
            slot(page,321,370,"");
         }
         if(index == 3) slot(page,321,105,"装备");
         if(index == 5) content.p2.visible = false;
         bag = clip("bagPanel");
         bag.name = "bagPanel";
         bag.p2.visible = false;
         bag.btn3.visible = false;
         page.addChild(bag);
         page.addChild(items);
         link(bag.btn1,showItems);
         link(bag.btn2,showItems);
         label(page,"灵魂",590,497,50);
         label(page,String(state.spirit),638,497,155);
         showItems(null);
      }

      private function slot(parentView:Sprite, px:int, py:int, title:String) : void
      {
         var box:MovieClip = MaterialManager.getIns().getMovieClip("min_body");
         box.gotoAndStop(1);
         box.x = px;
         box.y = py;
         parentView.addChild(box);
         label(parentView,title,px,py+18,60,0xFFE0BC);
      }

      private function showItems(e:MouseEvent) : void
      {
         var worn:Boolean = !e || e.currentTarget == bag.btn1;
         bag.btn1.gotoAndStop(worn ? 3 : 1);
         bag.btn2.gotoAndStop(worn ? 1 : 3);
         bag.p1.visible = worn;
         items.removeChildren();
         var i:int = 0;
         if(worn)
         {
            for(i = 0; i < 4; ++i)
            {
               if(bag.p1["icon"+i]) bag.p1["icon"+i].visible = false;
               slot(items,626 + (i % 2)*65,169 + int(i/2)*65,["武器","头盔","防具","饰品"][i]);
            }
            label(items,"1P装备",598,133,181);
         }
         else
         {
            for each(var mat:Object in state.materials)
            {
               label(items,mat.title,570,143+i*35,140);
               label(items,String(mat.count),710,143+i*35,95);
               ++i;
            }
         }
      }

      private function makeList(content:MovieClip) : void
      {
         content.container.visible = false;
         content.btn_gx.visible = false;
         for(var k:int = 1; k <= 3; ++k) content["btnGoGet"+k].visible = false;
         recipes = new Sprite();
         details = new Sprite();
         page.addChild(recipes);
         page.addChild(details);
         label(recipes,"麒麟崖系列",174,92,150);
         for(var i:int = 0; i < state.rows.length; ++i)
         {
            var mc:MovieClip = clip("makeItem");
            mc.name = String(i);
            mc.x = 188;
            mc.y = 128 + i*35;
            link(mc,pickRecipe);
            recipes.addChild(mc);
            label(mc,state.rows[i].name,0,3,127);
         }
         if(state.rows.length) pickRecipe(null);
      }

      private function pickRecipe(e:MouseEvent) : void
      {
         var index:int = e ? int(e.currentTarget.name) : 0;
         var row:Object = state.rows[index];
         details.removeChildren();
         for(var i:int = 0; i < state.rows.length; ++i)
         {
            MovieClip(recipes.getChildByName(String(i))).gotoAndStop(index == i ? 3 : 1);
         }
         label(details,row.name,476,86,210);
         var equip:Object = state.equipment[row.targetId];
         if(equip)
         {
            addRecipeIcon(equip.resourceId,581,142,1);
            var keys:Array = ["hpMax","mpMax","atk","phyDef","hit","dodge","critical","toughness","lucky","guardian"];
            var titles:Array = ["生命","魔法","攻击","防御","命中","闪避","暴击","韧性","幸运","守护"];
            var n:int = 0;
            for(var k:int = 0; k < keys.length; ++k)
            {
               var value:String = String(equip[keys[k]]);
               if(value.indexOf(";") < 0) continue;
               label(details,titles[k]+"  "+value.replace(";"," ~ "),498 + (n%2)*145,263 + int(n/2)*27,145);
               ++n;
            }
         }
         var ids:Array = row.consume_subType.split(",");
         var costs:Array = row.consume_count.split(",");
         for(i = 0; i < ids.length; ++i)
         {
            for each(var mat:Object in state.materials)
            {
               if(mat.id == int(ids[i]))
               {
                  var cx:int = 456 + i*125;
                  addRecipeIcon(mat.resourceId,cx,364,0.8);
                  label(details,mat.title,cx-62,384,124);
                  label(details,mat.count+" / "+costs[i],cx-62,405,124);
               }
            }
         }
         label(details,"配方预览，暂未开放打造",452,438,260);
      }

      // 每个图标跟随当前配方移除，快速切换时由 IconLoad 取消旧图片的回调。
      private function addRecipeIcon(resourceId:int, px:int, py:int, scale:Number) : void
      {
         var resource:Object = state.resources[resourceId];
         if(!resource || !resource.icon2) return;
         var icon:IconLoad = new IconLoad(details);
         icon.name = resource.icon2;
         icon.mouseEnabled = false;
         icon.mouseChildren = false;
         icon.x = px;
         icon.y = py;
         icon.scaleX = icon.scaleY = scale;
         icon.isCenter = true;
         icon.load(icon.getIconUrl(resource.icon2),-25,-25);
      }

      private function showHelp(e:MouseEvent) : void
      {
         if(helpText && helpText.parent)
         {
            removeChild(helpText);
            return;
         }
         helpText = new Sprite();
         helpText.graphics.beginFill(0x321D12,0.96);
         helpText.graphics.drawRoundRect(160,82,654,450,12,12);
         helpText.graphics.endFill();
         var t:TextField = label(helpText,"灵装功能预览，暂不消耗材料。点击关闭说明。\n\n"+state.help,183,96,610,0xFFE4B5);
         t.multiline = true;
         t.wordWrap = true;
         t.height = 420;
         helpText.addEventListener("click",showHelp);
         addChild(helpText);
      }

      private function label(box:Sprite, value:String, px:int, py:int, width:int, color:uint = 0x63270B) : TextField
      {
         var t:TextField = new TextField();
         t.defaultTextFormat = new TextFormat("Microsoft YaHei",15,color,true,null,null,null,null,"center");
         t.selectable = false;
         t.mouseEnabled = false;
         t.x = px;
         t.y = py;
         t.width = width;
         t.height = 25;
         t.text = value;
         box.addChild(t);
         return t;
      }
   }
}
