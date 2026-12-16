package modules.oldPlayerReturn.view
{
   import com.ywxgame.models.manager.OldPlayerReturnManager;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class OPRShopRewardView extends BasicView
   {
      
      protected var tabbar:McTabBar;
      
      protected var shop:Shop;
      
      protected var login:Login;
      
      protected var txtTip:TextField;
      
      protected var time:String;
      
      public function OPRShopRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("shopRewardPanel");
         this.createText();
         login = new Login(this.moduleName);
         shop = new Shop(this.moduleName);
         super.render();
         tabbar = this.getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
      }
      
      private function createText() : void
      {
         var _loc1_:Number = OldPlayerReturnManager.getIns().endTime;
         _loc1_ -= 1000;
         time = DateModelManager.getIns().getFullDatetimeOther(_loc1_);
         time = DateModelManager.getIns().getDateFormat(time,1,2);
         txtTip = this.createTitleText(370,525,199,"");
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
         login.removeFromParent();
         shop.removeFromParent();
         if(tabbar.tabbarIndex == 0)
         {
            _loc2_ = 500;
            this.addChild(login);
         }
         else
         {
            _loc2_ = 685;
            this.addChild(shop);
         }
         txtTip.text = ItemVoManager.getIns().getTipReplace(_loc2_,time);
      }
      
      public function updateShop() : void
      {
         if(shop)
         {
            shop.updateItem();
         }
      }
      
      public function updateReward() : void
      {
         if(login)
         {
            login.update();
         }
      }
      
      public function set getRewardHandler(param1:Function) : void
      {
         login.getRewardHandler = param1;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.OldPlayerReturnManager;
import models.vo.module.ItemVoManager;
import modules.loginReward.view.SevenDayLoginFashion;
import modules.shop.model.ShopProxy;
import modules.shop.view.ShopItemView;
import modules.utils.Unify;
import org.moon.event.MoonEvent;

class Shop extends ShopItemView
{
   
   protected var proxy:ShopProxy;
   
   public function Shop(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function render() : void
   {
      shopType = 20;
      super.render();
      mainPanel = addMovieClipAt("shopPanel");
      Unify.displayRank(items,3,1,1,108,176);
      Unify.hide(bgSpirit,txtSpirit);
      bgTicket.x = 650;
      bgTicket.y = 144;
      Unify.show(bgTicket,txtTicket);
      proxy = new ShopProxy();
      proxy.type = shopType;
      this.setData(proxy.data);
      this.setType(proxy.type);
   }
   
   override protected function onClick(param1:MoonEvent) : void
   {
      proxy.buy(param1.data);
   }
   
   override public function updateMoney() : void
   {
      txtTicket.text = Unify.getMoneyName("ticket") + Unify.ticket;
   }
   
   override public function dispose() : void
   {
      proxy = null;
      super.dispose();
   }
}

class Login extends SevenDayLoginFashion
{
   
   public function Login(param1:String)
   {
      super();
   }
   
   override protected function render() : void
   {
      this.moduleName = "oldPlayerReturn";
      mainPanel = addMovieClipAt("loginPanel");
      this.initView();
   }
   
   override protected function getData() : Array
   {
      return ItemVoManager.getIns().getConfigVosByKey("LandingRewardOtherReturnUser");
   }
   
   override protected function createPropBody() : void
   {
      onePageNum = 4;
      propMessage = createPropBodyMessage(256,449,onePageNum,onePageNum,12);
   }
   
   override public function update() : void
   {
      currDay = OldPlayerReturnManager.getIns().day;
      todayHasGet = OldPlayerReturnManager.getIns().todayIsGetReward;
      this.updateView();
   }
   
   override protected function setIcon() : void
   {
   }
}
