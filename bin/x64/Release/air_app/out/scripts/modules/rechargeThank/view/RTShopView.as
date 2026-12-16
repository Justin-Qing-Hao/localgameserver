package modules.rechargeThank.view
{
   import com.ywxgame.models.manager.RechargeManager;
   import com.ywxgame.models.manager.ShopMallManager;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.ShopVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class RTShopView extends BasicViewNumPage
   {
      
      public static var tabbarIndex:int = 0;
      
      private var tabbar:McTabBar;
      
      private var items:Array = [];
      
      private var allDatas:Array = [];
      
      private var currDatas:Array = [];
      
      private var txtMoney:TextField;
      
      private var btnNames:Array = ["btn0","btn1","btn2","btn3","btn4","btn5"];
      
      public function RTShopView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("shopPanel");
         super.render();
         createData();
         createItem();
         tabbar = this.getMcTabBar(btnNames);
         tabbar.tabbarIndex = 0;
         txtMoney = this.createTextField(664,111,134,25,"left",18);
         this.update();
      }
      
      private function createData() : void
      {
         var _loc2_:ShopVo = null;
         var _loc1_:Array = Unify.vos("Shop");
         for(var _loc3_:String in _loc1_)
         {
            _loc2_ = _loc1_[_loc3_];
            if(_loc2_.type == 33)
            {
               if(_loc2_.shelfTime == "-1" || DateModelManager.getIns().isTimeWithin(_loc2_.shelfTime,_loc2_.underTime))
               {
                  allDatas.push(_loc2_);
               }
            }
         }
      }
      
      public function updateLabel() : void
      {
         createNumPageBar(currDatas.length,794,516);
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 9;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,3,6,8,91,146);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc5_:ShopVo = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = tabbar.tabbarIndex;
         RTShopView.tabbarIndex = _loc2_;
         currDatas.length = 0;
         for(var _loc6_:String in allDatas)
         {
            _loc5_ = allDatas[_loc6_];
            if(_loc5_.tabLabel == _loc2_)
            {
               currDatas.push(_loc5_);
            }
         }
         _loc4_ = 0;
         while(_loc4_ < currDatas.length)
         {
            _loc5_ = currDatas[_loc4_];
            if(ShopMallManager.getIns().isLimit(_loc5_))
            {
               _loc3_ = ShopMallManager.getIns().getLimitCount(_loc5_);
               if(_loc3_ <= 0)
               {
                  _loc5_.order = 10000 + _loc4_;
               }
            }
            _loc4_++;
         }
         Unify.arraySortByParam(currDatas,"order");
         this.updateViewer(0);
         this.updateLabel();
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc2_:Item = null;
         var _loc5_:ShopVo = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = _loc4_ + param1 * onePageNum;
            if(_loc3_ < currDatas.length)
            {
               _loc5_ = currDatas[_loc3_];
               _loc2_ = items[_loc4_];
               _loc2_.visible = true;
               _loc2_.setData(_loc5_);
            }
            _loc4_++;
         }
      }
      
      public function update() : void
      {
         if(txtMoney)
         {
            txtMoney.text = "宝券：" + RechargeManager.getIns().baoquanCnt;
         }
         this.updateViewer(recordPage);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.RechargeManager;
import models.configs.CommonConfig;
import models.vo.module.RechargeActivityVo;
import modules.rechargeThank.view.RTShopView;
import modules.shop.view.ShopItem;
import modules.utils.Unify;

class Item extends ShopItem
{
   
   public function Item(param1:String)
   {
      super(param1,33);
   }
   
   override protected function checkShopTime() : void
   {
      var _loc5_:RechargeActivityVo = null;
      var _loc3_:Object = null;
      var _loc4_:String = null;
      var _loc1_:String = null;
      super.checkShopTime();
      this.mcBtn.buttonmc.visible = true;
      this.txtTimeItem.text = "";
      var _loc2_:Array = CommonConfig.totalRecharge.split(";");
      var _loc6_:int = RTShopView.tabbarIndex;
      if(_loc6_ > 0)
      {
         _loc5_ = Unify.vo(_loc2_[_loc6_],"RechargeActivity");
         _loc3_ = RechargeManager.getIns().getDataById(_loc5_.id);
         if(_loc3_ == null || _loc3_ && _loc3_.status < 1)
         {
            _loc4_ = Unify.tip(940);
            _loc1_ = _loc4_.split(";")[_loc6_];
            this.txtTimeItem.text = _loc1_;
            this.mcBtn.buttonmc.visible = false;
            return;
         }
      }
   }
}
