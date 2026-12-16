package modules.double11
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import localfix.LocalDouble11UI;
   import models.managers.UserModelManager;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class Double11Module extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      protected var txtTicket:TextField;
      
      protected var txtSpirit:TextField;
      
      protected var index:int = 0;
      
      public function Double11Module()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         Unify.imageGray(mainPanel.getChildAt(0));
         this.addChildAt(mainPanel,0);
         super.render();
         tabbar = getMcTabBar(["btn1","btn2"]);
         mainPanel["btn2"].y = mainPanel["btn1"].y;
         Unify.hide(mainPanel["btn1"],mainPanel["btn2"]);
         txtSpirit = createTextField(104,531,141,23,"left",16);
         txtTicket = createTextField(289,531,131,23,"left",16);
         updateMoney();
         getBtn("btn_recharge").addEventListener("click",onClick);
         LocalDouble11UI.label(this.mainPanel);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.newDispatchEvent("event-click");
      }
      
      public function updateMoney() : void
      {
         txtTicket.text = "点券：" + UserModelManager.getIns().getCurretPlayerInfo().pointTicket;
         txtSpirit.text = "灵魂：" + UserModelManager.getIns().getCurretPlayerInfo().spirit;
         LocalDouble11UI.balance(this.mainPanel);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      override public function setInitData(param1:Object) : void
      {
         index = LocalDouble11UI.index(param1);
         tabbar.tabbarIndex = index;
         if(index == 0)
         {
            mainPanel["btn2"].visible = false;
         }
         else
         {
            mainPanel["btn1"].visible = false;
         }
      }
   }
}

