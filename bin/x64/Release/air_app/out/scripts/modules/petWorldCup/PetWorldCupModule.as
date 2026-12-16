package modules.petWorldCup
{
   import com.ywxgame.models.manager.PwcManager;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import modules.utils.prop.ItemType;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class PetWorldCupModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var txtMoney:TextField;
      
      private var txtName:TextField;
      
      public function PetWorldCupModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         tabbar = this.getMcTabBar(["btn1","btn2","btn3","btn4"]);
         txtName = this.createTextField(425,33,90,21,"center",14,8134927);
         txtMoney = this.createTextField(756,67,158,24,"left",16);
         txtMoney.name = "txtMoney";
         mainPanel.addChild(txtMoney);
         help = new BasicHelp(mainPanel);
         help.displayEvent("txtMoney",896);
         this.updateMoney();
         if(this.getBtn("btn_help"))
         {
            this.getBtn("btn_help").addEventListener("mouseOver",onBtnHelpOver);
         }
      }
      
      protected function onBtnHelpOver(param1:MouseEvent) : void
      {
         TipsManager.getIns().showSimpleById(1262,param1.currentTarget as DisplayObject);
      }
      
      public function initConfig() : void
      {
         trace(PwcManager.getIns().helpVo);
         txtName.text = "第 " + PwcManager.getIns().helpVo.id + " 届";
         if(PwcManager.getIns().helpVo.area == 1)
         {
            tabbar.tabbarIndex = 0;
         }
         else
         {
            this.imageIsGray(this.getMc("btn1"),true);
            tabbar.setBtnNoEvents([0]);
            tabbar.tabbarIndex = 1;
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }
      
      public function setTabbar(param1:int) : void
      {
         tabbar.tabbarIndex = param1;
      }
      
      public function updateMoney() : void
      {
         txtMoney.text = ItemType.getMoneyName("petLeitaiPoint") + "：" + Unify.petLeitaiPoint;
      }
      
      override public function dispose() : void
      {
         if(this.getBtn("btn_help"))
         {
            this.getBtn("btn_help").removeEventListener("mouseOver",onBtnHelpOver);
         }
         super.dispose();
      }
   }
}

