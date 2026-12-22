package localfix
{
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.net.AssetManager;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.system.ApplicationDomain;
   import modules.utils.CreateComponent;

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
            display(args[0].loaderInfo.applicationDomain,null);
         }
         catch(error:Error)
         {
            failed();
         }
      }

      public function display(assets:ApplicationDomain, data:Object) : void
      {
         domain = assets;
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
         var count:int = 2;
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
         var count:int = 2;
         for(var i:int = 1; i <= count; ++i) panel["btn"+i].gotoAndStop(index == i ? 3 : 1);
      }
   }
}
