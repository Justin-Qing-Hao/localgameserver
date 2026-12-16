package modules.rechargeThank2
{
   import com.ywxgame.models.manager.RechargeManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class RechargeThank2Module extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var txtTime:TextField;
      
      public function RechargeThank2Module()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         txtTime = this.createTitleText(356,538,265,"",937,"center",16);
         tabbar = this.getMcTabBar(["btn1","btn2","btn3"]);
         tabbar.tabbarIndex = 0;
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(938);
         this.update();
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",tabbar.tabbarIndex);
         this.addChild(txtTime);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         _loc2_ = 0;
         while(_loc2_ < tabbar.buttonmcs.length)
         {
            _loc1_ = tabbar.buttonmcs[_loc2_];
            _loc1_.red.visible = false;
            if(_loc2_ == 0)
            {
               _loc1_.red.visible = RechargeManager.getIns().canGetRechargeReward;
            }
            else if(_loc2_ == 1)
            {
               _loc1_.red.visible = RechargeManager.getIns().totayCanGetLadingReward;
            }
            _loc2_++;
         }
      }
      
      public function setTabbar(param1:int) : void
      {
         tabbar.tabbarIndex = param1;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

