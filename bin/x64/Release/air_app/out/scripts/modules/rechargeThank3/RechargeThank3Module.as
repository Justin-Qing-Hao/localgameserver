package modules.rechargeThank3
{
   import com.ywxgame.models.manager.RechargeManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.BasicModule;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class RechargeThank3Module extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var txtTime:TextField;
      
      private var txtMoney:TextField;
      
      private var redPoint:MovieClip;
      
      public function RechargeThank3Module()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         redPoint = this.getMc("redPoint");
         txtTime = this.createTitleText(15,558,911,"",937,"center",18,0);
         txtMoney = this.createTextField(681,100,134,25,"left",18);
         mainPanel.addChild(txtMoney);
         tabbar = this.getMcTabBar(["btn1","btn2","btn3","btn4"]);
         tabbar.tabbarIndex = 0;
         this.update();
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.txtMoney.visible = tabbar.tabbarIndex != 1;
         this.getMc("timeItem").visible = this.txtMoney.visible;
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }
      
      public function showHide(param1:int) : void
      {
         redPoint.alpha = param1;
         this.getBtn("btn_zq").visible = !!param1;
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
               _loc1_.red.visible = RechargeManager.getIns().canRewardSuper;
            }
            else if(_loc2_ == 3)
            {
               _loc1_.red.visible = RechargeManager.getIns().canRewardConsume(1);
            }
            _loc2_++;
         }
         if(txtMoney)
         {
            txtMoney.text = "宝券：" + RechargeManager.getIns().baoquanCnt;
         }
         redPoint.visible = RechargeManager.getIns().midAtuRed;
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

