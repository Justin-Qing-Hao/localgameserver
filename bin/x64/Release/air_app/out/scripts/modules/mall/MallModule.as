package modules.mall
{
   import com.wdcgame.frame.ApplicationFacade;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import localfix.MallCatalog;
   import modules.BasicModule;
   import modules.mall.model.MallProxy;
   import modules.mall.view.SeekItemView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class MallModule extends BasicModule
   {
      
      protected var tabbar:McTabBar;
      
      protected var txtMoney:TextField;
      
      protected var seekView:SeekItemView;
      
      public function MallModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         initView();
      }
      
      protected function initView() : void
      {
         setNoMouseEvent(mainPanel["mcLight"]);
         seekView = new SeekItemView(mainPanel["seekPanel"]);
         seekView.setMaxChars(64);
         seekView.newAddEventListener("complete",onSeekCom);
         txtMoney = createTextField(217,521,140,25,"left",18,6233605);
         updateMoney();
         tabbar = getMcTabBar(["btn_zc","btn_tj","btn_dj","btn_sz","btn_cw","btn_zk","btn_jr","btn_cb"]);
         tabbar.tabbarIndex = 1;
         this.hide("btn_zc");
         this.checkHideJR_CB();
         this.btnLayout();
      }
      
      protected function onSeekCom(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      protected function btnLayout() : void
      {
         var _loc1_:Array = [mainPanel["btn_tj"],mainPanel["btn_dj"],mainPanel["btn_sz"],mainPanel["btn_cw"],mainPanel["btn_zk"]];
         var _loc3_:MovieClip = mainPanel["btn_jr"];
         var _loc2_:MovieClip = mainPanel["btn_cb"];
         if(_loc2_.visible)
         {
            _loc1_.push(_loc2_);
         }
         if(_loc3_.visible)
         {
            _loc1_.push(_loc3_);
         }
         Unify.displayRank(_loc1_,_loc1_.length,3,0,mainPanel["btn_zc"].x,mainPanel["btn_zc"].y);
         var _loc4_:MovieClip = _loc1_[_loc1_.length - 1];
         seekView.getMainPanel().x = _loc4_.x + _loc4_.width + 5;
      }
      
      protected function checkHideJR_CB() : void
      {
         var _loc1_:MallProxy = ApplicationFacade.getInstance().retrieveProxy("MallProxy") as MallProxy;
         if(_loc1_)
         {
            if(_loc1_.getMallData("btn_jr").length == 0)
            {
               this.hide("btn_jr");
            }
            if(_loc1_.getMallData("btn_cb").length == 0)
            {
               this.hide("btn_cb");
            }
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         MallCatalog.clearYuanbaoSearch(this);
         if(seekView != null)
         {
            var panel:MovieClip = seekView.getMainPanel();
            var i:int = 0;
            while(i < panel.numChildren)
            {
               var input:TextField = panel.getChildAt(i) as TextField;
               if(input != null && input.type == "input")
               {
                  input.text = "";
               }
               i++;
            }
         }
         var button:McButton = tabbar.getMcButtonByIndex(tabbar.tabbarIndex);
         this.newDispatchEvent("event-click",button.buttonmc.name);
      }
      
      public function updateMoney() : void
      {
         txtMoney.text = "点券：" + Unify.ticket;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(seekView)
         {
            seekView.dispose();
            seekView = null;
         }
      }
   }
}

