package modules.holidayWelfare
{
   import com.ywxgame.models.manager.HWManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import localfix.LocalHolidayUI;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   import org.moon.sun.McTabBar;
   
   public class HolidayWelfareModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var progress:McProgressBar;
      
      private var txtLevel:TextField;
      
      private var txtShow:TextField;
      
      private var txtTime:TextField;
      
      public function HolidayWelfareModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         LocalHolidayUI.seed();
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         tabbar = this.getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
         progress = this.getMcProgress(this.getMc("progress"));
         txtLevel = this.createTextField(161,104,48,27,"center",20,16777164);
         txtShow = this.createTextField(464,104,68,27,"center",20,16777215);
         this.createTitleText(232,76,92,"",658,"left");
         txtTime = this.createTitleText(346,545,248,"",660,"center",22,16777215,true);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(659);
         this.update();
         this.initBg();
         LocalHolidayUI.bind(this,this.txtTime);
      }
      
      private function initBg() : void
      {
         var frame:String;
         var fr:String;
         var iconUrl:String;
         var iconLoad:IconLoad;
         var btnShop:SimpleButton;
         var bg:MovieClip = this.getMc("bg");
         var name:String = HWManager.getIns().helpVo.bgFrameName;
         bg.gotoAndStop(name);
         frame = name.substr(1);
         fr = frame.substr(frame.length - 1);
         if(fr != "4")
         {
            this.getBtn("btn_close").y = 65;
            this.removeChild(txtTime);
            txtTime = this.createTitleText(346,544,248,"",660,"center",18);
         }
         else
         {
            this.getMc("btn1").y = 10;
            this.getMc("btn2").y = 10;
         }
         iconUrl = HWManager.getIns().helpVo.icon;
         if(iconUrl != "-1")
         {
            iconLoad = new IconLoad();
            mainPanel.addChildAt(iconLoad,2);
            iconLoad.move(146,145);
            iconLoad.load(iconLoad.getIconUrlByType("holidayWelfare",iconUrl));
         }
         btnShop = this.getSimpleButton("btn_shop_" + frame);
         btnShop.x = 794;
         btnShop.y = 140;
         this.addChild(btnShop);
         btnShop.addEventListener("click",(function():*
         {
            var openShop:Function;
            return openShop = function(param1:MouseEvent):void
            {
               Unify.openModule("shop",28);
            };
         })());
      }
      
      public function update() : void
      {
         var _loc1_:Object = HWManager.getIns().getLevelExp();
         progress.value = _loc1_.value;
         txtLevel.text = _loc1_.level + "档";
         txtShow.text = _loc1_.show;
         var _loc2_:Boolean = false;
         if(HWManager.getIns().getHasMoreWelfare(2))
         {
            this.getBtn("btnBuyWelfare").visible = false;
            _loc2_ = true;
         }
         this.getMc("buyIcon").visible = _loc2_;
         this.getBtn("btnBuyMoney").visible = !HWManager.getIns().isLevelMax;
         this.getBtn("btnGetReward").visible = HWManager.getIns().hasRewardRed;
         LocalHolidayUI.refresh();
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }
      
      override public function dispose() : void
      {
         LocalHolidayUI.unbind(this);
         super.dispose();
      }
   }
}

