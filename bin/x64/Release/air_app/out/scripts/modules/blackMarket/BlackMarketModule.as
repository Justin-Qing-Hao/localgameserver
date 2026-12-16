package modules.blackMarket
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.managers.VipModelManager;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeAbstract;
   import modules.utils.time.TimeFactory;
   import org.moon.event.MoonEvent;
   
   public class BlackMarketModule extends BasicModule
   {
      
      private var txtSpirit:TextField;
      
      private var txtTicket:TextField;
      
      private var txtTime:TextField;
      
      private var timeDown:ITime;
      
      private var items:Array = [];
      
      private var buyData:Object;
      
      private var isActive:Boolean = DateModelManager.getIns().isTimeWithinByActivityId(CommonConfig.blackMarketActivityId);
      
      public function BlackMarketModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         Unify.temporary(mainPanel.btn_refresh);
         createText();
         createItem();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(isActive ? 1258 : 1257);
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.isActive = isActive;
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,3,0,4,215,190);
         Unify.hide(items);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      private function createTime() : void
      {
         var _loc4_:Boolean = false;
         var _loc8_:int = 0;
         var _loc2_:Array = CommonConfig.blackMarketTime.split(";");
         var _loc6_:Date = DateModelManager.getIns().getServeDate();
         var _loc7_:Date = DateModelManager.getIns().getServeDate();
         var _loc5_:int = _loc6_.hours;
         var _loc1_:int = -1;
         _loc8_ = 0;
         while(_loc8_ < _loc2_.length)
         {
            _loc1_ = int(_loc2_[_loc8_]);
            if(_loc1_ > _loc5_)
            {
               _loc4_ = true;
               break;
            }
            _loc8_++;
         }
         if(_loc4_)
         {
            _loc7_.setHours(_loc1_);
         }
         else
         {
            _loc1_ = int(_loc2_[0]);
            _loc7_.setHours(_loc1_);
            _loc1_ = _loc7_.date + 1;
            _loc7_.setDate(_loc1_);
         }
         _loc7_.setMinutes(0);
         _loc7_.setSeconds(0);
         var _loc3_:int = (_loc7_.time - _loc6_.time) / 1000;
         timeDown = TimeFactory.getIns().createTime(this.moduleName);
         timeDown.setTimeStart(_loc3_);
         timeDown.showNum = 3;
         timeDown.setBackFunction(onTime);
         txtTime.text = "距离下批商品到达时间：" + TimeAbstract(timeDown).getTimeFormatByNum(_loc3_);
      }
      
      private function onTime(param1:Object) : void
      {
         txtTime.text = "距离下批商品到达时间：" + param1.show;
      }
      
      private function createText() : void
      {
         txtTime = createTextField(322,153,299,25,"left",18);
         txtSpirit = createTextField(229,449,161,23,"left");
         txtTicket = createTextField(414,449,161,23,"left");
         updateMoney();
      }
      
      private function updateButton() : void
      {
         var _loc1_:SimpleButton = getBtn("btn_refresh");
         var _loc2_:SimpleButton = getBtn("btn_free");
         _loc2_.y = _loc1_.y;
         _loc2_.visible = VipModelManager.getIns().getFreeblackMarketCount(isActive) > 0;
         _loc1_.visible = !_loc2_.visible;
      }
      
      public function updateMoney() : void
      {
         txtSpirit.text = "灵魂：" + Unify.spirit;
         txtTicket.text = "点券：" + Unify.ticket;
         this.updateButton();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Item = null;
         GameData.serverTime = param1.serverTime;
         buyData = param1.blackMarket.data;
         createTime();
         var _loc4_:Array = [];
         for(var _loc2_ in buyData)
         {
            if(isActive)
            {
               _loc4_.push(Unify.vo(_loc2_,"BlackMarket_activity"));
            }
            else
            {
               _loc4_.push(Unify.vo(_loc2_,"BlackMarket"));
            }
         }
         Unify.arraySortByParam(_loc4_,"stallNum");
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_ = items[_loc5_];
            _loc2_ = _loc4_[_loc5_].id;
            _loc3_.setData({
               "id":_loc2_,
               "num":buyData[_loc2_]
            });
            _loc3_.visible = true;
            _loc5_++;
         }
      }
      
      public function get BM_GETDATA() : String
      {
         var _loc1_:String = isActive ? "_activity" : "";
         return "scene.shopHandler.getBlackMarket" + _loc1_;
      }
      
      public function get BM_BUY() : String
      {
         var _loc1_:String = isActive ? "_activity" : "";
         return "scene.shopHandler.buyBlackMarket" + _loc1_;
      }
      
      public function get BM_REFRESH() : String
      {
         var _loc1_:String = isActive ? "_activity" : "";
         return "scene.shopHandler.forceRefreshBlackMarket" + _loc1_;
      }
      
      public function get BM_REFRESH_FREE() : String
      {
         var _loc1_:String = isActive ? "_activity" : "";
         return "scene.shopHandler.freeForceRefreshBlackMarket" + _loc1_;
      }
      
      public function get ticketNum() : Number
      {
         var _loc1_:int = isActive ? EveryDaySetting.getIns().blackMarketTicketNum_activity : EveryDaySetting.getIns().blackMarketTicketNum;
         return CommonConfig.blackMarketTicketMaxNum - _loc1_;
      }
      
      override public function dispose() : void
      {
         TimeFactory.getIns().removeTime(this.moduleName);
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.BlackMarketVo;
import models.vo.players.ItemVo;
import modules.shop.view.ShopItem;
import modules.utils.Unify;
import org.moon.TipsManager;

class Item extends ShopItem
{
   
   private var label:MovieClip;
   
   private var bmVo:BlackMarketVo;
   
   protected var btnBuy:SimpleButton;
   
   protected var txtZk:TextField;
   
   public var isActive:Boolean;
   
   public function Item(param1:String)
   {
      super(param1);
   }
   
   override protected function initialization() : void
   {
      tipType = "mall";
      mainPanel = getMovieClip("shopItem");
      this.addChild(mainPanel);
      shopLabel = mainPanel["icon"];
      label = mainPanel["label"];
      txtName = createTextField(92,15,78,26,"left",18);
      txtPrice = createTextField(92,42,98,23,"left",16,0);
      btnBuy = getBtn("btnBuy");
      btnBuy.addEventListener("click",onClick);
      propMessage = createPropBodyMessage(25,28,1);
      mainPanel.addChildAt(propMessage,1);
      propBody = propMessage.propBodys[0];
      txtZk = createTextField(4,2,13,20,"center",14,16777215);
      label.addChild(txtZk);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"vo":bmVo});
   }
   
   override public function setData(param1:Object) : void
   {
      if(param1.num != 0)
      {
         btnBuy.visible = false;
         shopLabel.visible = !btnBuy.visible;
      }
      else
      {
         btnBuy.visible = true;
         shopLabel.visible = !btnBuy.visible;
      }
      if(isActive)
      {
         bmVo = Unify.vo(param1.id,"BlackMarket_activity");
      }
      else
      {
         bmVo = Unify.vo(param1.id,"BlackMarket");
      }
      txtName.text = bmVo.name;
      label.gotoAndStop(bmVo.lable);
      label.visible = bmVo.lable != 0;
      removePropBodyAll(propMessage);
      var _loc2_:ItemVo = new ItemVo();
      _loc2_.setItemIdNum(int(bmVo.sell_subType),bmVo.sell_count);
      propBody.addPropByItemVo(_loc2_);
      addPropBodyEvent(propMessage);
      setMoney();
      txtZk.text = "";
      if(bmVo.lable == 6)
      {
         txtZk.text = "" + bmVo.discount;
      }
   }
   
   override protected function setMoney() : void
   {
      var _loc3_:Array = ["#f01d01","#000000"];
      var _loc1_:int = label.visible == true ? 0 : 1;
      var _loc2_:String = _loc3_[_loc1_];
      switch(bmVo.consume_subType)
      {
         case "spirit":
            txtPrice.htmlText = TipsManager.selectColor("灵魂：" + bmVo.consume_count,_loc2_);
            break;
         case "ticket":
            txtPrice.htmlText = TipsManager.selectColor("点券：" + bmVo.consume_count,_loc2_);
      }
   }
}
