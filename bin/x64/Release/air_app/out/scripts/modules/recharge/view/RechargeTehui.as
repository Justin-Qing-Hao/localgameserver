package modules.recharge.view
{
   import com.ywxgame.models.manager.RechargeManager;
   import com.ywxgame.models.manager.ShopMallManager;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.RechargeTehuiVo;
   import models.vo.module.ShopVo;
   import models.vo.players.ItemVo;
   import modules.recharge.iface.IRecharge;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class RechargeTehui extends RechargeBasic implements IRecharge
   {
      
      protected var txtTitle:TextField;
      
      protected var txtNum:TextField;
      
      protected var txtMoney:TextField;
      
      protected var items:Array = [];
      
      protected var vo:RechargeTehuiVo;
      
      protected var shopVo:ShopVo;
      
      public function RechargeTehui()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("rechargeTehui");
         super.render();
         initView();
      }
      
      override protected function initView() : void
      {
         btnClose = mainPanel["btn_close"];
         btnRecharge = mainPanel["btn_recharge"];
         btnClose.addEventListener("click",onClick);
         btnRecharge.addEventListener("click",onClick);
         this.addBtnEventByName("btn_get");
         setNoMouseEvent(mainPanel["mcLight"]);
         txtTime = this.createTitleText(562,522,230,"",0,"center",16,16762532);
         this.createTitleText(120,437,700,"",892,"center",16,16776174,true,9250065);
         txtTitle = this.createTextField(373,75,205,25,"center",16,16776174,true,9250065);
         txtNum = this.createTextField(427,479,67,20,"center",14,16767689);
         txtMoney = this.createTextField(548,484,109,25,"left",18,16767346);
         setData();
      }
      
      private function setData() : void
      {
         var _loc2_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:Item = null;
         var _loc6_:Array = Unify.vos("RechargeTehui");
         var _loc7_:String = DateModelManager.getIns().getYearMonthDate(GameData.serverTime);
         var _loc5_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _loc6_.length)
         {
            vo = _loc6_[_loc8_];
            if(vo.date.indexOf(_loc7_) >= 0)
            {
               _loc5_ = vo.shopIds.split(";");
               _loc2_ = vo.haohuaShopId;
               break;
            }
            _loc8_++;
         }
         if(_loc5_.length == 0)
         {
            alert(0,"找不到当前日期" + _loc7_);
            return;
         }
         _loc8_ = 0;
         while(_loc8_ < 6)
         {
            _loc3_ = new Item(this.moduleName);
            _loc3_.newAddEventListener("event-click",onClickBuy);
            _loc3_.setData(_loc5_[_loc8_]);
            items.push(_loc3_);
            this.addChild(_loc3_);
            _loc8_++;
         }
         Unify.displayRank(items,3,0,-2,121,107);
         shopVo = Unify.vo(_loc2_,"Shop");
         var _loc1_:Array = shopVo.sell_subType.split(";")[0].split(",");
         var _loc4_:Array = shopVo.sell_count.split(";")[0].split(",");
         propMessage = this.createPropBodyMessage(215,474,3,3,10);
         _loc8_ = 0;
         while(_loc8_ < _loc1_.length)
         {
            propMessage.propBodys[_loc8_].addPropByItemVo(new ItemVo(_loc1_[_loc8_],_loc4_[_loc8_]));
            _loc8_++;
         }
         this.addPropBodyEvent(propMessage);
         txtTime.text = vo.tipsId;
         update();
      }
      
      override public function update() : void
      {
         var _loc5_:int = 0;
         var _loc3_:Item = null;
         var _loc4_:int = RechargeManager.getIns().tehuiPoint;
         txtTitle.text = Unify.tip(891,_loc4_);
         var _loc2_:int = RechargeManager.getIns().haohuaPoint;
         txtNum.text = "已购买" + _loc2_ + "/" + shopVo.consume_count;
         var _loc1_:int = ShopMallManager.getIns().getShopLimitNumById(shopVo.id);
         if(_loc1_ == 0)
         {
            this.show("btn_get");
            this.hide("ylq");
         }
         else
         {
            this.hide("btn_get");
            this.show("ylq");
            txtNum.text = "";
         }
         _loc5_ = 0;
         while(_loc5_ < 6)
         {
            _loc3_ = items[_loc5_];
            _loc3_.update();
            _loc5_++;
         }
         txtMoney.text = "点券：" + Unify.ticket;
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         this.sendMessage(shopVo.id);
      }
      
      protected function onClickBuy(param1:MoonEvent) : void
      {
         this.sendMessage(Number(param1.data));
      }
      
      protected function sendMessage(param1:int) : void
      {
         var id:int = param1;
         var buyShopBack:* = function(param1:*):void
         {
            RechargeManager.getIns().updateTehui(param1);
            proxy.buyShopBack(param1);
         };
         var proxy:RequestProxy = new RequestProxy();
         var param:Object = {
            "shopId":id,
            "count":1
         };
         proxy.sendMessage("scene.shopHandler.buy",buyShopBack,param);
      }
      
      override public function dispose() : void
      {
         this.removeBtnEventByName("btn_get");
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.ShopMallManager;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ShopVo;
import models.vo.players.ItemVo;
import modules.basic.BasicItem;
import modules.utils.Unify;

class Item extends BasicItem
{
   
   private var txtOld:TextField;
   
   private var txtNew:TextField;
   
   private var vo:ShopVo;
   
   public function Item(param1:String = null)
   {
      super(param1);
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("ewtItem");
      this.txtName = this.createTextField(70,0,93,27,"center",18,8468496,true,16774367);
      this.txtOld = this.createTextField(20,92,85,23);
      this.txtNew = this.createTextField(119,92,85,23);
      this.propMessage = this.createPropBodyMessage(20,30,3,3,5);
      this.addBtnEventByName("btn");
   }
   
   public function setData(param1:int) : void
   {
      var _loc4_:int = 0;
      vo = Unify.vo(param1,"Shop");
      txtName.text = vo.name;
      txtOld.text = "点券：" + String(vo.originalPrice);
      txtNew.text = "点券：" + vo.consume_count.split(",")[0];
      var _loc2_:Array = vo.sell_subType.split(";")[0].split(",");
      var _loc3_:Array = vo.sell_count.split(";")[0].split(",");
      _loc4_ = 0;
      while(_loc4_ < _loc2_.length)
      {
         propMessage.propBodys[_loc4_].addPropByItemVo(new ItemVo(_loc2_[_loc4_],_loc3_[_loc4_]));
         _loc4_++;
      }
      this.addPropBodyEvent(propMessage);
   }
   
   public function update() : void
   {
      var _loc1_:int = ShopMallManager.getIns().getShopLimitNumById(vo.id);
      if(_loc1_ == 0)
      {
         this.show("btn");
         this.hide("ylq");
      }
      else
      {
         this.hide("btn");
         this.show("ylq");
      }
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var e:MouseEvent = param1;
      againSure(0,"你确定花费" + vo.consume_count.split(",")[0] + "点券购买" + vo.name + "吗？",true).backFunction = (function():*
      {
         var callBack:Function;
         return callBack = function():void
         {
            newDispatchEvent("event-click",vo.id);
         };
      })();
   }
   
   override public function dispose() : void
   {
      super.dispose();
      this.removeBtnEventByName("btn");
   }
}
