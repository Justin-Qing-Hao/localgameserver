package modules.union.view.myUnion
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.UnionManager;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicHelp;
   import modules.basic.BasicViewNumPageNextPrev;
   import modules.union.view.utils.UnionWhBuy;
   import modules.union.view.utils.UnionWhLog;
   import modules.union.view.utils.UnionWhSell;
   import modules.union.view.utils.UnionWhSetBuy;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class UnionWarehouseView extends BasicViewNumPageNextPrev
   {
      
      private var tabbar:McTabBar;
      
      private var buy:UnionWhBuy;
      
      private var sell:UnionWhSell;
      
      private var log:UnionWhLog;
      
      private var setBuy:UnionWhSetBuy;
      
      private var bag:BagView;
      
      private var warehouse:Warehouse;
      
      private var txtMoney:TextField;
      
      public function UnionWarehouseView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("unionWarehouse");
         super.render();
         this.createTitleText(372,521,238,"捐献蛮荒材料可获得蛮荒魂石",826);
         bag = new BagView();
         bag.move(558,148);
         bag.newAddEventListener("event-click",onSell);
         this.addChild(bag);
         warehouse = new Warehouse();
         warehouse.move(168,148);
         warehouse.newAddEventListener("event-click",onBuy);
         this.addChild(warehouse);
         buy = new UnionWhBuy(this.moduleName);
         sell = new UnionWhSell(this.moduleName);
         buy.newAddEventListener("event-click",onSend);
         sell.newAddEventListener("event-click",onSend);
         log = new UnionWhLog(this.moduleName);
         this.addChild(log);
         setBuy = new UnionWhSetBuy(this.moduleName);
         setBuy.newAddEventListener("event-click",onSend);
         txtMoney = this.createTextField(138,67,175,28,"left",16,16765011,true,6365696);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(823);
         tabbar = this.getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
         this.update();
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         log.visible = tabbar.tabbarIndex == 1;
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }
      
      protected function onSend(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      protected function onBuy(param1:MoonEvent) : void
      {
         this.addChild(buy);
         buy.setData(param1.data);
      }
      
      protected function onSell(param1:MoonEvent) : void
      {
         this.addChild(sell);
         sell.setData(param1.data);
      }
      
      public function openSetBuy() : void
      {
         this.addChild(setBuy);
         UnionWhSetBuy(setBuy).update();
      }
      
      public function update() : void
      {
         var _loc4_:Number = UnionManager.getIns().warehouseHelp.itemId;
         var _loc2_:String = ItemVoManager.getIns().getPropName(_loc4_);
         var _loc1_:int = BagModelManager.getIns().commonItems.getItemNumById(_loc4_);
         var _loc6_:int = 101026013;
         var _loc5_:String = ItemVoManager.getIns().getPropName(_loc6_);
         var _loc3_:int = BagModelManager.getIns().commonItems.getItemNumById(_loc6_);
         txtMoney.text = _loc2_ + ":" + _loc1_ + "    " + _loc5_ + ":" + _loc3_ + "    联盟贡献:" + UnionManager.getIns().unionMoney;
         bag.update();
         warehouse.update();
         log.update();
      }
   }
}

import com.peachpit.aas3wdp.iterators.IIterator;
import com.ywxgame.models.manager.BagModelManager;
import com.ywxgame.models.manager.EveryDaySetting;
import com.ywxgame.models.manager.UnionManager;
import flash.text.TextField;
import models.vo.players.ItemVo;
import modules.basic.BasicBagView;
import modules.utils.Unify;

class BagView extends BasicBagView
{
   
   protected var txtNum:TextField;
   
   public function BagView()
   {
      super();
      this.onePageNum = 16;
      createBag(16,4);
      this.showTip();
      this.update();
   }
   
   public function update() : void
   {
      var _loc2_:ItemVo = null;
      var _loc1_:Array = [];
      var _loc3_:IIterator = BagModelManager.getIns().commonItems.iterator;
      _loc3_.reset();
      while(_loc3_.hasNext())
      {
         _loc2_ = _loc3_.next() as ItemVo;
         if(_loc2_.configVo.propType == 1045)
         {
            _loc1_.push(_loc2_);
         }
      }
      Unify.arraySortByParam(_loc1_,"id",true);
      this.clear();
      this.setItemVosAndPos(_loc1_,133,268);
      this.updateText();
   }
   
   protected function showTip() : void
   {
      this.createTitleText(18,306,212,"",819,"left",18,0);
      this.txtNum = this.createTitleText(43,334,165,"今日可捐献次数：10",822);
   }
   
   protected function updateText() : void
   {
      var _loc1_:int = UnionManager.getIns().warehouseHelp.sellMaxDayNum;
      var _loc2_:int = EveryDaySetting.getIns().leagueSellItemCnt;
      this.txtNum.text = Unify.tip(822,_loc1_ - _loc2_);
      this.txtNum.visible = _loc1_ != 9999;
   }
}

class Warehouse extends BagView
{
   
   public function Warehouse()
   {
      super();
   }
   
   override public function update() : void
   {
      var _loc1_:Number = NaN;
      var _loc2_:int = 0;
      var _loc5_:ItemVo = null;
      var _loc3_:Array = [];
      var _loc4_:Object = UnionManager.getIns().getWarehouse();
      for(var _loc6_:String in _loc4_)
      {
         _loc1_ = Number(_loc6_);
         _loc2_ = int(_loc4_[_loc6_]);
         if(_loc2_ > 0)
         {
            _loc5_ = new ItemVo(_loc1_,_loc2_);
            _loc3_.push(_loc5_);
         }
      }
      Unify.arraySortByParam(_loc3_,"id",true);
      this.clear();
      this.setItemVosAndPos(_loc3_,133,268);
      this.updateText();
   }
   
   override protected function showTip() : void
   {
      this.createTitleText(18,306,212,"",820,"center",18,0);
      this.txtNum = this.createTitleText(43,334,165,"今日可购买次数：10",821);
   }
   
   override protected function updateText() : void
   {
      var _loc2_:int = UnionManager.getIns().warehouseHelp.buyMaxDayNum2;
      var _loc3_:int = EveryDaySetting.getIns().leagueBuyItemCnt;
      var _loc1_:int = _loc2_ - _loc3_;
      _loc1_ = _loc1_ > 0 ? _loc1_ : 0;
      this.txtNum.text = Unify.tip(821,_loc1_);
      this.txtNum.visible = false;
   }
}
