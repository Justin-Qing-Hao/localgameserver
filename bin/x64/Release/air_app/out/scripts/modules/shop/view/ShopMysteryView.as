package modules.shop.view
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.module.MysteryShopVo;
   import modules.basic.BasicHelp;
   import modules.utils.DisplayObjectTips;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   
   public class ShopMysteryView extends ShopItemView
   {
      
      protected var txtNum:TextField;
      
      protected var count:int = 0;
      
      public var btnRecharge:SimpleButton = MaterialManager.getIns().getSimpleButton("btn_add");
      
      private var objTips:DisplayObjectTips;
      
      public function ShopMysteryView()
      {
         super();
         onePageNum = 5;
      }
      
      override protected function render() : void
      {
         mainPanel = getMovieClip("mysteryPanel");
         this.addChild(mainPanel);
         getBtn("btnAdd").addEventListener("click",onBuyNum);
         bgTicket = addMovieClip("moneyBg",487,116);
         bgSpirit = addMovieClip("moneyBg",672,116);
         txtTicket = createTextField(5,2,131,23,"left",16,6233605);
         txtSpirit = createTextField(5,2,141,23,"left",16,6233605);
         bgTicket.addChild(txtTicket);
         bgSpirit.addChild(txtSpirit);
         this.addChild(btnRecharge);
         btnRecharge.x = bgTicket.x + 150;
         btnRecharge.y = bgTicket.y + 2;
         objTips = new DisplayObjectTips();
         objTips.addEvent(btnRecharge,254);
         txtNum = createTextField(90,521,188,25);
         mainPanel.addChild(txtNum);
         createItem();
         Unify.temporary(mainPanel.btnAdd);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1256);
      }
      
      protected function onBuyNum(param1:MouseEvent) : void
      {
         this.newDispatchEvent("change");
      }
      
      override protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MysteryItem = null;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new MysteryItem();
            _loc1_.showBack();
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,onePageNum,6,6,94,156);
      }
      
      override public function setData(param1:Object) : void
      {
         datas = param1.vos;
         count = param1.count;
         createNumPageBar(datas.length,460,519);
         updateNum();
         updateMoney();
      }
      
      public function updateNum() : void
      {
         var _loc1_:int = VipModelManager.getIns().getCountByLevel(CommonConfig.mysteryShopNum);
         var _loc2_:int = _loc1_ - count;
         txtNum.text = "今日剩余购买次数：" + _loc2_;
      }
      
      override public function updateMoney() : void
      {
         txtTicket.text = "点券：" + UserModelManager.getIns().getCurretPlayerInfo().pointTicket;
         txtSpirit.text = "灵魂：" + UserModelManager.getIns().getCurretPlayerInfo().spirit;
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc2_:MysteryItem = null;
         var _loc5_:MysteryShopVo = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc2_ = items[_loc4_];
            _loc2_.showBack();
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < datas.length)
         {
            _loc5_ = datas[_loc4_];
            _loc3_ = _loc5_.stallNum - 1;
            _loc2_ = items[_loc3_];
            _loc2_.showFront();
            _loc2_.setData(_loc5_);
            _loc4_++;
         }
      }
      
      override public function dispose() : void
      {
         if(mainPanel)
         {
            getBtn("btnAdd").removeEventListener("click",onBuyNum);
         }
         super.dispose();
      }
   }
}

