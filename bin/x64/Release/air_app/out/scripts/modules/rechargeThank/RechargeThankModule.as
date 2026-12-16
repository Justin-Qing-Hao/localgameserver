package modules.rechargeThank
{
   import com.ywxgame.models.manager.RechargeManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class RechargeThankModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var txtTime:TextField;
      
      public function RechargeThankModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         txtTime = this.createTitleText(356,526,265,"",937);
         tabbar = this.getMcTabBar(["btn1","btn2","btn3","btn4"]);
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
            else if(_loc2_ == 2)
            {
               _loc1_.red.visible = RechargeManager.getIns().totayCanGetLadingReward;
            }
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

