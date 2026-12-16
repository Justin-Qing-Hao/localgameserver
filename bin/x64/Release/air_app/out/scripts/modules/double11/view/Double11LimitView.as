package modules.double11.view
{
   import modules.shop.view.ShopItem;
   import modules.shop.view.ShopItemView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class Double11LimitView extends ShopItemView
   {
      
      private var getReward:GetReward;
      
      private var selectPanel:SelectPanel;
      
      private var currShopItem:ShopItem;
      
      public function Double11LimitView()
      {
         super();
      }
      
      override protected function render() : void
      {
         onePageNum = 6;
         shopType = 3;
         mainPanel = addMovieClip("limitPanel");
         createItem();
         Unify.displayRank(items,2,6,8,363,115);
         getReward = new GetReward(mainPanel);
         getReward.newAddEventListener("event-click",onReward);
         this.addChild(getReward);
         selectPanel = new SelectPanel(this.moduleName);
         selectPanel.newAddEventListener("event-click",onBuy);
      }
      
      override public function setData(param1:Object) : void
      {
         datas = param1 as Array;
         createNumPageBar(datas.length,728,524);
      }
      
      protected function onBuy(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      protected function onReward(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-up",param1.data);
      }
      
      override protected function onClick(param1:MoonEvent) : void
      {
         currShopItem = param1.currentTarget as ShopItem;
         this.addChild(selectPanel);
         selectPanel.setData(param1.data);
         selectPanel.setCurrShopItem(currShopItem);
      }
      
      override public function updateMoney() : void
      {
      }
      
      override public function updateItem() : void
      {
         super.updateItem();
         if(selectPanel)
         {
            selectPanel.updateItem();
         }
      }
      
      public function updateReward() : void
      {
         getReward.update();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.manager.BagModelManager;
import com.ywxgame.models.manager.Double11RewardManager;
import com.ywxgame.models.manager.ShopMallManager;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.Double11LandingVo;
import models.vo.module.ItemVoManager;
import models.vo.module.ShopVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.shop.view.ShopItem;
import modules.utils.CreateComponent;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.event.MoonEvent;
import org.moon.sun.McTabBar;

class GetReward extends BasicView
{
   
   private var icon:MovieClip;
   
   private var btn:SimpleButton;
   
   protected var propBody:PropBody;
   
   protected var allDay:int = 30;
   
   protected var currDay:int = 0;
   
   public function GetReward(param1:MovieClip)
   {
      this.mainPanel = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      propMessage = createPropBodyMessage(113,381,3,3,19,0);
      icon = mainPanel["getIcon"];
      btn = mainPanel["btn_get"];
      btn.addEventListener("click",onClick);
      initData();
   }
   
   public function update() : void
   {
      if(Double11RewardManager.getIns().todayIsGetReward)
      {
         btn.visible = false;
      }
      else
      {
         btn.visible = true;
      }
      icon.visible = !btn.visible;
   }
   
   private function initData() : void
   {
      var _loc4_:int = 0;
      var _loc2_:ItemVo = null;
      update();
      var _loc3_:int = Double11RewardManager.getIns().day;
      var _loc5_:Double11LandingVo = ItemVoManager.getIns().getConfigVoById(_loc3_ + 1,"Double11Landing") as Double11LandingVo;
      var _loc1_:Array = _loc5_.itemId.split(";");
      _loc4_ = 0;
      while(_loc4_ < _loc1_.length)
      {
         propBody = propMessage.propBodys[_loc4_];
         _loc2_ = new ItemVo();
         _loc2_.setItemIdNum(_loc1_[_loc4_],0);
         propBody.addPropByItemVo(_loc2_);
         _loc4_++;
      }
      addPropBodyEvent(propMessage);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click");
   }
}

class SelectPanel extends BasicView implements IData
{
   
   private var tabbar:McTabBar;
   
   private var vo:ShopVo;
   
   private var discountItems:Array;
   
   private var defaultSelect:int = 0;
   
   private var selects:Array = [0.3,0.5,0.7];
   
   private var remains:Array;
   
   private var money:int;
   
   private var txtName:TextField;
   
   private var txtCurr:TextField;
   
   private var txtOld:TextField;
   
   private var txtZK1:TextField;
   
   private var txtZK2:TextField;
   
   private var txtZK3:TextField;
   
   private var currShopItem:ShopItem;
   
   public function SelectPanel(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("selectPanel");
      tabbar = getMcTabBar(["btn1","btn2","btn3"]);
      getBtn("btn_close").addEventListener("click",onClick);
      getBtn("btn_buy").addEventListener("click",onClick);
      propMessage = createPropBodyMessage(440,135,1);
      txtName = createTextField(394,201,156,27,"center",20,0);
      txtCurr = createTextField(355,236,105,22,"center",16,16711680);
      txtOld = createTextField(470,236,105,22,"center",16);
      txtZK1 = createTextField(346,413,71,25,"left",18);
      txtZK2 = createTextField(435,413,71,25,"left",18);
      txtZK3 = createTextField(519,413,71,25,"left",18);
      createTextField(347,332,10,10,"left",18).text = "请选择要使用的折扣券";
   }
   
   private function setRemain() : void
   {
      var _loc3_:int = 0;
      var _loc2_:int = 0;
      remains = [];
      discountItems = vo.discountItems.split(";");
      discountItems.sort(16);
      var _loc1_:Array = [txtZK1,txtZK2,txtZK3];
      _loc3_ = 0;
      while(_loc3_ < discountItems.length)
      {
         _loc2_ = BagModelManager.getIns().getUseItemNumById(discountItems[_loc3_]);
         _loc1_[_loc3_].text = "剩:" + _loc2_;
         remains.push(_loc2_);
         _loc3_++;
      }
      defaultSelect = 0;
      _loc3_ = 0;
      while(_loc3_ < remains.length)
      {
         if(remains[_loc3_] > 0)
         {
            defaultSelect = _loc3_;
            break;
         }
         _loc3_++;
      }
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      if(param1.currentTarget == getBtn("btn_close"))
      {
         this.removeFromParent();
      }
      else
      {
         if(ShopMallManager.getIns().isLimit(currShopItem.vo))
         {
            if(currShopItem.getNumLimit() == 0)
            {
               CreateComponent.createAutoWarnBar("",3,146);
               return;
            }
         }
         if(remains[tabbar.tabbarIndex] > 0)
         {
            if(Unify.isEnough(vo.consume_subType,money))
            {
               this.newDispatchEvent("event-click",{
                  "shopId":vo.id,
                  "itemId":discountItems[tabbar.tabbarIndex]
               });
            }
         }
         else
         {
            alert(271);
         }
      }
   }
   
   public function setData(param1:Object) : void
   {
      trace(param1);
      vo = ItemVoManager.getIns().getConfigVoById(param1.shopId,"Shop") as ShopVo;
      setRemain();
      tabbar.tabbarIndex = defaultSelect;
      removePropBodyAll(propMessage);
      var _loc2_:ItemVo = new ItemVo();
      _loc2_.setItemIdNum(int(vo.sell_subType),0);
      propMessage.propBodys[0].addPropByItemVo(_loc2_);
      addPropBodyEvent(propMessage);
      txtName.text = vo.name;
      txtOld.text = Unify.getMoneyName(vo.consume_subType) + vo.consume_count;
   }
   
   public function setCurrShopItem(param1:ShopItem) : void
   {
      currShopItem = param1;
      updateNumLimit();
   }
   
   private function updateNumLimit() : void
   {
      if(ShopMallManager.getIns().isLimit(currShopItem.vo))
      {
         propMessage.propBodys[0].addFenShu(String(currShopItem.getNumLimit()),16711680);
      }
      else
      {
         propMessage.propBodys[0].addFenShu("");
      }
   }
   
   override protected function onTabbarChange(param1:MoonEvent) : void
   {
      money = int(vo.consume_count) * selects[tabbar.tabbarIndex];
      txtCurr.text = Unify.getMoneyName(vo.consume_subType) + money;
   }
   
   public function updateItem() : void
   {
      setRemain();
      updateNumLimit();
   }
}
