package modules.shop
{
   import flash.display.MovieClip;
   import models.configs.CommonConfig;
   import modules.BasicModule;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class ShopModule extends BasicModule
   {
      
      protected var title:MovieClip;
      
      protected var tabbar:McTabBar;
      
      protected var type:int;
      
      protected var iconLoad:IconLoad = new IconLoad();
      
      public function ShopModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         this.initView();
      }
      
      protected function initView() : void
      {
         tabbar = getMcTabBar(["btn1","btn2"]);
         title = mainPanel["title"];
         title.stop();
         title.removeChildren();
         title.addChild(iconLoad);
         iconLoad.newAddEventListener("complete",onComplete);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",tabbar.tabbarIndex);
      }
      
      public function setTitle(param1:int) : void
      {
         this.type = param1;
         Unify.hide(tabbar.buttonmcs);
         if(param1 == 0)
         {
            Unify.show(tabbar.buttonmcs);
            tabbar.tabbarIndex = 0;
         }
         else if(param1 == 100)
         {
            Unify.show(tabbar.buttonmcs);
            tabbar.tabbarIndex = 1;
         }
         var _loc2_:int = param1 == 100 ? 0 : param1;
         var _loc3_:String = CommonConfig.shopTitle.split(";")[_loc2_] + ".png";
         iconLoad.load(iconLoad.getIconUrl("shop/" + _loc3_),-25,-25);
      }
      
      protected function onComplete(param1:MoonEvent) : void
      {
         iconLoad.x = -iconLoad.width >> 1;
         iconLoad.y = -iconLoad.height >> 1;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

