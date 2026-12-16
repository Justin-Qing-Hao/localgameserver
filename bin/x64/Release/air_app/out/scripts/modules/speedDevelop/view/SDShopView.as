package modules.speedDevelop.view
{
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.GlobalBuyVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class SDShopView extends BasicViewNumPage
   {
      
      private var datas:Array;
      
      private var items:Array = [];
      
      private var txtMoney1:TextField;
      
      private var txtMoney2:TextField;
      
      public function SDShopView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = this.addMovieClip("shopPanel");
         super.render();
         txtMoney1 = this.createTextField(124,491,137,23,"left",16,16505310);
         txtMoney2 = this.createTextField(292,491,137,23,"left",16,16505310);
         onePageNum = 3;
         createItem();
         updateText();
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,onePageNum,25,0,115,150);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setData(param1:Object) : void
      {
         datas = param1 as Array;
         createNumPageBar(datas.length,705,487);
      }
      
      public function updateItem() : void
      {
         updateViewer(recordPage);
         updateText();
      }
      
      protected function updateText() : void
      {
         txtMoney1.text = "点券：" + UserModelManager.getIns().getCurretPlayerInfo().pointTicket;
         txtMoney2.text = "灵魂：" + UserModelManager.getIns().getCurretPlayerInfo().spirit;
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc2_:Item = null;
         var _loc5_:GlobalBuyVo = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         Unify.updateData(items,true);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = _loc4_ + param1 * onePageNum;
            if(_loc3_ < datas.length)
            {
               _loc5_ = datas[_loc3_];
               _loc2_ = items[_loc4_];
               _loc2_.updateData(false);
               _loc2_.setData(_loc5_);
            }
            _loc4_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.ShopMallManager;
import flash.display.MovieClip;
import flash.text.TextField;
import models.managers.DateModelManager;
import models.vo.module.GlobalBuyVo;
import models.vo.players.ItemVo;
import modules.shop.view.ShopItem;
import modules.utils.Unify;
import modules.utils.time.ITime;
import modules.utils.time.TimeFactory;

class Item extends ShopItem
{
   
   private var txtOld:TextField;
   
   private var txtRemain:TextField;
   
   private var txtBuy:TextField;
   
   private var txtDiscount:TextField;
   
   private var ygIcon:MovieClip;
   
   private var line:MovieClip;
   
   private var discountBg:MovieClip;
   
   private var nextShow:MovieClip;
   
   private var id:String = "";
   
   public function Item(param1:String)
   {
      super(param1);
   }
   
   override protected function initialization() : void
   {
      tipType = "mall";
      mainPanel = getMovieClip("shopItem");
      this.addChild(mainPanel);
      txtName = createTextField(46,103,121,28,"center",18,0);
      txtPrice = createTextField(26,130,163,22,"center",16,16711680);
      txtOld = createTextField(26,154,163,22,"center",16,13400155);
      txtRemain = createTextField(26,187,163,22,"center",16);
      txtBuy = createTextField(26,194,163,22,"center",16);
      txtTimeItem = createTextField(26,258,163,22,"center",16,16711680);
      txtDiscount = createTextField(10,70,50,22,"center",20,16777215);
      txtDiscount.rotation = -45;
      mcBtn = createMcMoreButton("btnBuy");
      ygIcon = mainPanel["ygIcon"];
      line = mainPanel["line"];
      discountBg = mainPanel["discountBg"];
      nextShow = mainPanel["nextShow"];
      this.addChild(line);
      discountBg.addChild(txtDiscount);
      propMessage = createPropBodyMessage(79,41,1);
      mainPanel.addChildAt(propMessage,1);
      propBody = propMessage.propBodys[0];
   }
   
   public function updateData(param1:Boolean) : void
   {
      if(param1)
      {
         Unify.show(nextShow);
         Unify.hide(mcBtn,ygIcon,propBody,txtName,txtPrice,txtOld,txtRemain,txtBuy,txtTimeItem,line,discountBg);
      }
      else
      {
         Unify.hide(nextShow);
         Unify.show(mcBtn,ygIcon,propBody,txtName,txtPrice,txtOld,txtRemain,txtBuy,txtTimeItem,line,discountBg);
      }
   }
   
   override public function setData(param1:Object) : void
   {
      vo = GlobalBuyVo(param1);
      removePropBodyAll(propMessage);
      var _loc3_:* = vo.consume_type;
      if("coin" === _loc3_)
      {
         setMoney();
      }
      var _loc2_:ItemVo = new ItemVo();
      _loc2_.setItemIdNum(int(vo.sell_subType),0);
      propBody.addPropByItemVo(_loc2_);
      propBody.prop.data["noMoney"] = true;
      addPropBodyEvent(propMessage);
      txtName.text = vo.name;
      txtPrice.text = "现价：" + vo.consume_count + Unify.getMoneyName(vo.consume_subType,false);
      if(GlobalBuyVo(vo).discount > 0)
      {
         Unify.show(line,discountBg,txtOld,txtDiscount);
         txtOld.text = "原价：" + GlobalBuyVo(vo).originalPrice + Unify.getMoneyName(vo.consume_subType,false);
         txtDiscount.text = GlobalBuyVo(vo).discount + "折";
      }
      else
      {
         Unify.hide(line,discountBg,txtOld,txtDiscount);
      }
      checkShopLimit();
      checkShopTime();
      updateItem();
      setMcBtnVisible();
   }
   
   public function updateItem() : void
   {
      var _loc1_:int = int(GlobalBuyVo(vo).globalBuyCount);
      if(GlobalBuyVo(vo).displayCount == 1)
      {
         txtRemain.text = "剩余库存：" + _loc1_;
      }
      else
      {
         txtRemain.text = "";
      }
      ygIcon.gotoAndStop(_loc1_ > 0 ? 1 : 2);
      if(_loc1_ == 0)
      {
         ygIcon.visible = true;
      }
   }
   
   override protected function checkShopTime() : void
   {
      var _loc2_:Number = NaN;
      var _loc1_:ITime = null;
      TimeFactory.getIns().removeTime(id);
      var _loc3_:String = vo.shelfTime;
      if(DateModelManager.getIns().getRemainTimeByStr(_loc3_) > 0)
      {
         txtTimeItem.text = "上架时间：" + DateModelManager.getIns().getDateFormat(_loc3_,1,3);
         txtTimeItem.textColor = 16711680;
         ygIcon.visible = true;
      }
      else
      {
         txtTimeItem.textColor = 6233605;
         ygIcon.visible = false;
         id = String(vo.id);
         _loc2_ = DateModelManager.getIns().getRemainTimeByStr(vo.underTime);
         _loc1_ = TimeFactory.getIns().createTime(id);
         _loc1_.setBackFunction(onTime);
         _loc1_.showNum = 3;
         _loc1_.setTimeStart(_loc2_);
      }
   }
   
   private function setMcBtnVisible() : void
   {
      if(numLimit <= 0 || ygIcon.visible)
      {
         mcBtn.buttonIsEnabled(false);
      }
      else
      {
         mcBtn.buttonIsEnabled(true);
      }
   }
   
   private function onTime(param1:Object) : void
   {
      txtTimeItem.text = "下架时间：" + DateModelManager.getIns().getTimeString(vo.underTime);
   }
   
   override public function checkShopLimit() : void
   {
      numLimit = ShopMallManager.getIns().getLimitCount(vo);
      if(vo.weekPurchaseMaxNum > 0 || vo.purchaseMaxNum > 0 || vo.dayPurchaseMaxNum > 0)
      {
         txtBuy.text = "还可以购买 " + numLimit + " 次";
      }
      else
      {
         txtBuy.text = "";
      }
   }
   
   override public function dispose() : void
   {
      TimeFactory.getIns().removeTime(id);
      super.dispose();
   }
}
