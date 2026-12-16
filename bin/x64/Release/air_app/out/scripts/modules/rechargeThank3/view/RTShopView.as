package modules.rechargeThank3.view
{
   import com.ywxgame.models.manager.RechargeManager;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.RechargeActivityVo;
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
         this.checkTabbarIndex();
         this.update();
      }
      
      private function checkTabbarIndex() : void
      {
         var _loc6_:int = 0;
         var _loc1_:int = 0;
         var _loc5_:RechargeActivityVo = null;
         var _loc3_:Object = null;
         var _loc2_:Array = CommonConfig.totalRecharge.split(";");
         var _loc4_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc1_ = int(_loc2_[_loc6_]);
            if(_loc1_ > 0)
            {
               _loc5_ = Unify.vo(_loc2_[_loc6_],"RechargeActivity");
               _loc3_ = RechargeManager.getIns().getDataById(_loc5_.id);
               if(_loc3_ && _loc3_.status >= 1)
               {
                  _loc4_++;
               }
            }
            _loc6_++;
         }
         tabbar.tabbarIndex = _loc4_ >= btnNames.length ? btnNames.length - 1 : _loc4_;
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
         createNumPageBar(currDatas.length,480,512);
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 5;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,onePageNum,-2,0,77,135);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      private function checkRole(param1:int) : Boolean
      {
         var _loc2_:int = UserModelManager.getIns().playerUserVo1.charId;
         var _loc3_:int = int(String(_loc2_).substr(3,1));
         if(param1 == _loc3_)
         {
            return true;
         }
         if(UserModelManager.getIns().playerUserVo2)
         {
            _loc2_ = UserModelManager.getIns().playerUserVo2.charId;
            _loc3_ = int(String(_loc2_).substr(3,1));
            if(param1 == _loc3_)
            {
               return true;
            }
         }
         return false;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc3_:ShopVo = null;
         var _loc2_:int = tabbar.tabbarIndex;
         RTShopView.tabbarIndex = _loc2_;
         currDatas.length = 0;
         for(var _loc4_:String in allDatas)
         {
            _loc3_ = allDatas[_loc4_];
            if(_loc3_.tabLabel == _loc2_)
            {
               if(_loc3_.roleConditions == 0 || checkRole(_loc3_.roleConditions))
               {
                  currDatas.push(_loc3_);
               }
            }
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
         this.updateViewer(recordPage);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.RechargeManager;
import com.ywxgame.models.manager.ShopMallManager;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.configs.CommonConfig;
import models.vo.module.FashionVo;
import models.vo.module.ItemVoManager;
import models.vo.module.RechargeActivityVo;
import models.vo.module.ShopVo;
import models.vo.players.ItemVo;
import modules.rechargeThank3.view.RTShopView;
import modules.shop.view.ShopItem;
import modules.utils.IconLoad;
import modules.utils.MaterialManager;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.TipsManager;

class Item extends ShopItem
{
   
   private var iconLoad:IconLoad;
   
   private var icon:MovieClip;
   
   private var shopTip:MovieClip;
   
   private var txtTip:TextField;
   
   public function Item(param1:String)
   {
      super(param1,33);
   }
   
   override protected function initialization() : void
   {
      tipType = "mall";
      mainPanel = getMovieClip("shopItem");
      this.addChild(mainPanel);
      shopLabel = MaterialManager.getIns().getMovieClip("shopLabel");
      shopLabel.x = shopLabel.y = 3;
      mainPanel.addChild(shopLabel);
      line = mainPanel["line"];
      bgOpenItem = new MovieClip();
      bgTimeItem = new MovieClip();
      bgOpenItem.y = bgTimeItem.y;
      txtOpenItem = createTextField(0,2,215,23,"center",16,6233605);
      bgOpenItem.addChild(txtOpenItem);
      txtTimeItem = createTextField(0,317,162,23,"center",13,16711680);
      this.addChild(txtTimeItem);
      mcBtn = createMcMoreButton("btnBuy");
      this.setPosByShopType();
      txtOldPrice = createTextField(10,214,141,26,"center",16,6233605);
      txtLimitCount = this.createTextField(3,33,19,18,"center",13,16777215);
      mainPanel.addChild(txtLimitCount);
      txtLabel = this.createTextField(5,2,13,20,"center",14,16777215);
      mainPanel.addChild(txtLabel);
      Unify.hide(bgOpenItem,bgTimeItem);
      iconLoad = new IconLoad();
      icon = this.getMc("icon");
      icon.addChild(iconLoad);
      icon.addEventListener("mouseOver",this.onMouseOver);
      propBody = new PropBody(new MovieClip());
      propBody.x = icon.width;
      propBody.x = icon.height;
      shopTip = this.getMc("shopTip");
      shopTip.addEventListener("mouseOver",onMoveOver);
      txtTip = this.createTextField(23,338,85,23);
   }
   
   protected function onMouseOver(param1:MouseEvent) : void
   {
      TipsManager.getIns().ShowPropTips(propBody.prop,icon,tipType);
   }
   
   override protected function setPosByShopType() : void
   {
      txtName = createTextField(31,129,99,21,"center",15,0);
      txtPrice = createTextField(10,185,141,23,"center",16,16711680);
      this.createMcNumberBar();
   }
   
   override protected function setMoney() : void
   {
      mcBtn.currentPage = 1;
      var _loc1_:String = Unify.getMoneyName(vo.consume_subType,false);
      if(vo.originalPrice > 0)
      {
         if(line)
         {
            Unify.show(txtOldPrice,line);
         }
         txtOldPrice.text = "原价：" + vo.originalPrice + _loc1_;
         txtPrice.text = "现价：" + vo.consume_count + _loc1_;
      }
      else
      {
         if(line)
         {
            Unify.hide(txtOldPrice,line);
         }
         txtPrice.text = "价值：" + vo.consume_count + _loc1_;
      }
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc7_:FashionVo = null;
      if(mcNumberBar)
      {
         mcNumberBar.reset();
      }
      vo = ShopVo(param1);
      var _loc3_:int = int(vo.label == 0 ? 10 : vo.label);
      shopLabel.gotoAndStop(_loc3_);
      shopLabel.visible = vo.label != 0;
      txtLabel.text = "";
      if(vo.discount > 0)
      {
         txtLabel.text = "" + vo.discount;
      }
      setMoney();
      checkShopLimit();
      checkShopTime();
      iconLoad.clearData();
      var _loc5_:Object = Unify.vo(int(vo.sell_subType));
      var _loc2_:Object = ItemVoManager.getIns().getResourceVo(_loc5_.resourceId);
      iconLoad.load(iconLoad.getIconUrl(_loc2_.icon4));
      txtName.text = vo.name;
      var _loc6_:ItemVo = new ItemVo(_loc5_.id);
      propBody.removeProp();
      propBody.addPropByItemVo(_loc6_);
      if(vo.sell_type == "fashion")
      {
         _loc7_ = ItemVoManager.getIns().getConfigVoById(_loc6_.id,"Fashion") as FashionVo;
         param1 = _loc7_.cloneToObject();
         _loc6_.exp = _loc7_.fashionExp;
         for(var _loc4_:String in param1)
         {
            if(_loc6_.hasOwnProperty(_loc4_))
            {
               if(int(param1[_loc4_]) > 0)
               {
                  _loc6_[_loc4_] = param1[_loc4_];
               }
            }
         }
      }
   }
   
   override protected function checkShopTime() : void
   {
      var _loc8_:String = null;
      var _loc3_:String = null;
      var _loc4_:Array = null;
      var _loc2_:int = 0;
      var _loc7_:Array = null;
      var _loc1_:int = 0;
      super.checkShopTime();
      this.mcBtn.buttonmc.visible = true;
      this.txtTimeItem.text = "";
      var _loc5_:Array = CommonConfig.totalRecharge.split(";");
      var _loc10_:int = RTShopView.tabbarIndex;
      var _loc9_:RechargeActivityVo = Unify.vo(_loc5_[_loc10_],"RechargeActivity");
      var _loc6_:Object = RechargeManager.getIns().getDataById(_loc9_.id);
      if(_loc10_ > 0)
      {
         if(_loc6_ == null || _loc6_ && _loc6_.status < 1)
         {
            _loc8_ = Unify.tip(940);
            _loc3_ = _loc8_.split(";")[_loc10_];
            this.txtTimeItem.text = _loc3_;
            this.mcBtn.buttonmc.visible = false;
         }
      }
      shopTip.visible = false;
      txtTip.text = "";
      txtLimitCount.text = "";
      if(this.vo.extTicket)
      {
         shopTip.visible = true;
         _loc4_ = this.vo.extTicket.split(";");
         _loc2_ = 0;
         if(_loc6_)
         {
            _loc2_ = Unify.getIndexByArrayAndValue(_loc4_,_loc6_.ticket);
         }
         _loc7_ = this.vo.extTicketMaxNum.split(";");
         _loc1_ = int(_loc7_[_loc2_]);
         numLimit = ShopMallManager.getIns().getShopLimitNumById(this.vo.id);
         txtTip.text = "限购：" + numLimit + "/" + _loc1_;
      }
      else if(this.vo.purchaseMaxNum > 0)
      {
         _loc1_ = int(this.vo.purchaseMaxNum);
         numLimit = _loc1_ - ShopMallManager.getIns().getLimitCount(this.vo);
         txtTip.text = "限购：" + numLimit + "/" + _loc1_;
      }
      numLimit = 1;
   }
   
   public function onMoveOver(param1:MouseEvent) : void
   {
      var _loc6_:int = 0;
      var _loc5_:String = this.vo.describe;
      var _loc4_:Array = this.vo.extTicket.split(";");
      var _loc3_:Array = this.vo.extTicketMaxNum.split(";");
      var _loc2_:Array = [];
      _loc6_ = 0;
      while(_loc6_ < _loc4_.length)
      {
         _loc2_.push(_loc4_[_loc6_]);
         _loc2_.push(_loc3_[_loc6_]);
         _loc6_++;
      }
      _loc5_ = Unify.getReplaces(_loc5_,_loc2_);
      TipsManager.getIns().showSimple(_loc5_,shopTip);
   }
   
   override public function dispose() : void
   {
      icon.removeEventListener("mouseOver",this.onMouseOver);
      super.dispose();
   }
}
