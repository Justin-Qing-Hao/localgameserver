package modules.double11.view
{
   import models.vo.module.GlobalBuyVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNextPrevNumBar;
   
   public class Double11DiscountView extends BasicViewNumPage
   {
      
      private var datas:Array;
      
      private var items:Array = [];
      
      protected var numberBar:McNextPrevNumBar;
      
      public function Double11DiscountView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("discountPanel");
         super.render();
         onePageNum = 3;
         createItem();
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
         Unify.displayRank(items,onePageNum,5,0,95,137);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setData(param1:Object) : void
      {
         datas = param1 as Array;
         createNumPageBarNew(datas.length,750,524);
      }
      
      protected function createNumPageBarNew(param1:*, param2:int, param3:int) : void
      {
         if(numberBar)
         {
            numberBar.removeFromParent(true);
            numberBar.newRemoveEventListener("change",onNumberBarChange);
            numberBar = null;
         }
         numberBar = new McNextPrevNumBar();
         numberBar.newAddEventListener("change",onNumberBarChange);
         var _loc4_:int = param1 / 3 <= 6 ? 6 : 5;
         numberBar.setPageNum(_loc4_);
         numberBar.setData(Math.ceil(param1 / 3));
         numberBar.createPageBar(param2,param3);
         this.addChild(numberBar);
      }
      
      protected function onNumberBarChange(param1:MoonEvent) : void
      {
         recordPage = int(param1.data) - 1;
         this.updateViewer(recordPage);
      }
      
      public function updateItem() : void
      {
         updateViewer(recordPage);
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
import localfix.LocalDouble11UI;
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
      mainPanel = getMovieClip("discountItem");
      this.addChild(mainPanel);
      txtName = createTextField(61,110,121,28,"center",20,0);
      txtPrice = createTextField(42,137,163,22,"center",16,16711680);
      txtOld = createTextField(42,162,163,22,"center",16,13400155);
      txtRemain = createTextField(42,288,163,22,"center",16);
      txtBuy = createTextField(42,231,163,22,"center",16);
      txtTimeItem = createTextField(42,309,163,22,"center",16,16711680);
      txtDiscount = createTextField(10,70,50,22,"center",20,16777215);
      txtDiscount.rotation = -45;
      mcBtn = createMcMoreButton("btnBuy");
      ygIcon = mainPanel["ygIcon"];
      line = mainPanel["line"];
      discountBg = mainPanel["discountBg"];
      nextShow = mainPanel["nextShow"];
      this.addChild(line);
      discountBg.addChild(txtDiscount);
      propMessage = createPropBodyMessage(94,48,1);
      mainPanel.addChildAt(propMessage,1);
      propBody = propMessage.propBodys[0];
      this.createMcNumberBar();
   }
   
   public function updateData(param1:Boolean) : void
   {
      var _loc2_:MovieClip = mainPanel["numMc"];
      if(param1)
      {
         Unify.show(nextShow);
         Unify.hide(_loc2_,mcBtn,ygIcon,propBody,txtName,txtPrice,txtOld,txtRemain,txtBuy,txtTimeItem,line,discountBg);
      }
      else
      {
         Unify.hide(nextShow);
         Unify.show(_loc2_,mcBtn,ygIcon,propBody,txtName,txtPrice,txtOld,txtRemain,txtBuy,txtTimeItem,line,discountBg);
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
      if(LocalDouble11UI.isLocal())
      {
         LocalDouble11UI.updateRemain(vo,txtRemain,ygIcon);
         return;
      }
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
      if(LocalDouble11UI.isLocal())
      {
         LocalDouble11UI.time(txtTimeItem,ygIcon);
         return;
      }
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
      if(LocalDouble11UI.isLocal())
      {
         this.numLimit = LocalDouble11UI.remaining(vo);
         txtBuy.text = "本档今日可购 " + numLimit + " 次";
         mcNumberBar.totalPage = numLimit;
         mcNumberBar.reset();
         return;
      }
      numLimit = ShopMallManager.getIns().getLimitCount(vo);
      if(vo.weekPurchaseMaxNum > 0 || vo.purchaseMaxNum > 0 || vo.dayPurchaseMaxNum > 0)
      {
         txtBuy.text = "还可以购买 " + numLimit + " 次";
      }
      else
      {
         txtBuy.text = "";
      }
      if(Unify.hasP2 && vo.purchaseMaxNum_double > 0)
      {
         numLimit = ShopMallManager.getIns().getLimitCountDouble(vo);
         txtBuy.text = "还可以购买 " + numLimit + " 次";
      }
      mcNumberBar.totalPage = numLimit;
      mcNumberBar.reset();
   }
   
   override public function dispose() : void
   {
      TimeFactory.getIns().removeTime(id);
      super.dispose();
   }
}
