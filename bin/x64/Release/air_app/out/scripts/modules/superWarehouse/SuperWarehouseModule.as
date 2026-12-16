package modules.superWarehouse
{
   import flash.text.TextField;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import modules.warehouse.model.WarehouseProxy;
   import org.moon.event.MoonEvent;
   
   public class SuperWarehouseModule extends BasicModule
   {
      
      private var bag:ItemBag;
      
      private var warehouse:WarehouseBag;
      
      private var sellBuyView:SellBuyView;
      
      private var txtBag:TextField;
      
      public function SuperWarehouseModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1062);
         bag = new ItemBag(mainPanel["bag"]);
         warehouse = new WarehouseBag(mainPanel["warehouse"]);
         bag.newAddEventListener("change",onClick);
         warehouse.newAddEventListener("change",onClick);
         bag.newAddEventListener("event-click",onClick);
         warehouse.newAddEventListener("event-click",onClick);
         bag.newAddEventListener("BAG_EXTEND",onClick);
         warehouse.newAddEventListener("BAG_EXTEND",onClick);
         sellBuyView = new SellBuyView(this.moduleName);
         sellBuyView.newAddEventListener("event-click",onSend);
         this.createTitleText(242,550,450,"",1061,"center",14,16763904);
         txtBag = this.createTextField(113,109,200,21,"left",14,16771022);
         this.updateText();
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(param1.type == "change")
         {
            bag.setIndex(int(param1.data));
            warehouse.setIndex(int(param1.data));
         }
         else if(param1.type == "event-click")
         {
            this.addChild(sellBuyView);
            sellBuyView.setData(param1);
         }
         else if(param1.type == "BAG_EXTEND")
         {
            this.newDispatchEvent(param1.type,param1.data);
         }
      }
      
      protected function onSend(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data,param1.dataType);
      }
      
      public function updateItem() : void
      {
         bag.updateItem();
         warehouse.updateItem();
         this.updateText();
         this.removeCover();
      }
      
      public function updateText() : void
      {
         var _loc2_:Number = WarehouseProxy.currSpacePoint;
         var _loc1_:Number = WarehouseProxy.totalSpacePoint;
         txtBag.text = Unify.tip(1060,[_loc2_,_loc1_]);
      }
      
      override public function dispose() : void
      {
         if(bag)
         {
            bag.dispose();
            bag = null;
            warehouse.dispose();
            warehouse = null;
            sellBuyView.dispose();
            sellBuyView = null;
         }
         super.dispose();
      }
   }
}

import com.wdcgame.engine.model.LevelRecordVO;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import flash.utils.setTimeout;
import models.configs.CommonConfig;
import models.vo.module.ItemVoManager;
import models.vo.module.SuperWarehouseVo;
import models.vo.players.ItemVo;
import modules.backpack.view.BagView;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import modules.utils.MaterialManager;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import modules.warehouse.model.WarehouseProxy;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McNumberBar;

class ItemBag extends BagView
{
   
   protected var sellBuyType:int;
   
   protected var datas:Array = [];
   
   public function ItemBag(param1:MovieClip)
   {
      types = ["equipment","item common","item use"];
      this.mainPanel = param1;
      super();
      this.setTypes();
      this.sellBuyType = 0;
   }
   
   protected function setTypes() : void
   {
   }
   
   override protected function updateSpirit() : void
   {
   }
   
   override protected function initialization() : void
   {
      onePageNum = 25;
      propMessage = this.createPropBodyMessage(0,38,onePageNum,5,5,5);
      mainPanel.addChild(propMessage);
      tabbar = this.getMcTabBar(["btn0","btn1","btn2"]);
      mainPanel["btn0"].visible = 0;
      tabbar.tabbarIndex = 1;
      this.updateIndex();
   }
   
   override protected function onNumberBarChange(param1:MoonEvent) : void
   {
      var _loc5_:int = 0;
      var _loc3_:Object = null;
      bm.type = types[tabbar.tabbarIndex];
      datas = [];
      var _loc4_:Array = Unify.vos("SuperWarehouse",false);
      var _loc2_:Object = {};
      _loc5_ = 0;
      while(_loc5_ < _loc4_.length)
      {
         _loc2_[_loc4_[_loc5_].id] = 1;
         _loc5_++;
      }
      bm.iterator.reset();
      while(bm.iterator.hasNext())
      {
         _loc3_ = bm.iterator.next();
         if(_loc2_[_loc3_.id])
         {
            datas.push(_loc3_);
         }
      }
      super.onNumberBarChange(param1);
   }
   
   override protected function updateViewer(param1:int) : void
   {
      var _loc7_:int = 0;
      var _loc6_:int = 0;
      var _loc5_:ItemVo = null;
      var _loc2_:PropBody = null;
      var _loc3_:int = 0;
      var _loc4_:String = null;
      if(sellBuyType == 1)
      {
         super.updateViewer(param1);
         return;
      }
      removePropBodyAll(propMessage);
      _loc7_ = 0;
      while(_loc7_ < onePageNum)
      {
         _loc6_ = _loc7_ + onePageNum * param1;
         _loc5_ = datas[_loc6_];
         _loc2_ = propMessage.propBodys[_loc7_];
         _loc2_.removeIcon();
         _loc2_.removeEventListener("mouseOver",onOpenBagHandler);
         _loc2_.removeEventListener("mouseOut",onOpenBagHandler);
         _loc2_.removeEventListener("mouseUp",onOpenBagHandler);
         if(_loc5_)
         {
            _loc2_.addPropByItemVo(_loc5_);
         }
         if(_loc6_ >= bm.itemMax && hasLock)
         {
            _loc2_.addIcon(MaterialManager.getIns().getBitmap("lock"),10,10);
            _loc3_ = _loc6_ + 1;
            _loc4_ = _loc3_ >= 100 ? "" + _loc3_ : "0" + _loc3_;
            _loc2_.data = this.getIndexData(_loc4_);
            _loc2_.buttonMode = true;
            _loc2_.addEventListener("mouseOver",onOpenBagHandler);
            _loc2_.addEventListener("mouseOut",onOpenBagHandler);
            _loc2_.addEventListener("mouseUp",onOpenBagHandler);
         }
         _loc7_++;
      }
      addPropBodyEvent(propMessage);
   }
   
   override protected function onTabbarChange(param1:MoonEvent) : void
   {
      this.newDispatchEvent("change",tabbar.tabbarIndex);
   }
   
   public function setIndex(param1:int) : void
   {
      tabbar.setTabbarIndexNoEvent(param1);
      this.updateIndex();
   }
   
   override public function updateItem() : void
   {
      bm.type = types[tabbar.tabbarIndex];
      super.updateItem();
   }
   
   protected function updateIndex() : void
   {
      bm.type = types[tabbar.tabbarIndex];
      createBarNum();
   }
   
   override protected function createBarNum() : void
   {
      this.createBarNumByMax(CommonConfig.packMaxNum);
   }
   
   protected function createBarNumByMax(param1:int) : void
   {
      var _loc2_:int = bm.itemMax + 25;
      _loc2_ = _loc2_ > param1 ? param1 : _loc2_;
      this.createNumPageBarNew(_loc2_,185,363);
      if(numberBar)
      {
         mainPanel.addChild(numberBar);
      }
   }
   
   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(_loc2_.prop && param1.type == "mouseOver")
      {
         TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,tipType);
      }
      else
      {
         this.newDispatchEvent("event-click",_loc2_.prop.itemVo,sellBuyType);
      }
   }
   
   override public function dispose() : void
   {
      this.removePropBodyAll(propMessage);
      propMessage.removeFromParent(true);
      propMessage = null;
   }
}

class WarehouseBag extends ItemBag
{
   
   public function WarehouseBag(param1:MovieClip)
   {
      super(param1);
      this.sellBuyType = 1;
   }
   
   override protected function setTypes() : void
   {
      types = ["equipment","item common wh spuer","item use wh spuer"];
      typeNames = ["装备仓库","材料仓库","消耗品仓库"];
      openBackIndex = 4;
      setTimeout(this.updateIndex,50);
   }
   
   override protected function createBarNum() : void
   {
      this.createBarNumByMax(CommonConfig.superPackageNumMax);
   }
}

class SellBuyView extends BasicView
{
   
   private var txtTop:TextField;
   
   private var txtBottom:TextField;
   
   private var names:Array;
   
   protected var mcNumberBar:McNumberBar;
   
   private var sellBuyType:int = 0;
   
   private var voDis:Object = {};
   
   public function SellBuyView(param1:String)
   {
      var _loc3_:int = 0;
      super();
      this.moduleName = param1;
      mainPanel = this.addMovieClip("sellBuyPanel");
      this.txtTop = this.createTextField(247,215,458,25,"center",18,16741120,true);
      this.txtBottom = this.createTextField(247,390,458,25,"center",14,5251584);
      propMessage = this.createPropBodyMessage(445,247,1);
      this.createMcNumberBar();
      names = ["btn_close","btnMax","btnSure"];
      _loc3_ = 0;
      while(_loc3_ < names.length)
      {
         this.addBtnEventByName(names[_loc3_]);
         _loc3_++;
      }
      var _loc2_:Array = Unify.vos("SuperWarehouse",false);
      _loc3_ = 0;
      while(_loc3_ < _loc2_.length)
      {
         voDis[_loc2_[_loc3_].id] = _loc2_[_loc3_];
         _loc3_++;
      }
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var _loc3_:Object = null;
      var _loc2_:String = param1.currentTarget.name;
      switch(_loc2_)
      {
         case names[0]:
            this.removeFromParent();
            break;
         case names[1]:
            mcNumberBar.setCurrentPageAndUpdatePage(mcNumberBar.totalPage);
            break;
         case names[2]:
            if(canDo)
            {
               _loc3_ = {
                  "itemId":propMessage.propBodys[0].prop.ID,
                  "count":mcNumberBar.currentPage
               };
               this.newDispatchEvent("event-click",_loc3_,sellBuyType);
               this.removeFromParent();
            }
      }
   }
   
   public function get canDo() : Boolean
   {
      var _loc2_:LevelRecordVO = null;
      var _loc1_:Number = Number(propMessage.propBodys[0].prop.ID);
      var _loc3_:SuperWarehouseVo = voDis[_loc1_];
      if(sellBuyType == 0)
      {
         _loc2_ = ItemVoManager.getIns().getLevelRecordById(_loc3_.dungeonId_in);
         if(_loc2_.passNum == 0)
         {
            alert(0,Unify.tip(1063,_loc2_.levelConfig.name));
            return false;
         }
      }
      else if(sellBuyType == 1)
      {
         _loc2_ = ItemVoManager.getIns().getLevelRecordById(_loc3_.dungeonId_out);
         if(_loc2_.passNum == 0)
         {
            alert(0,Unify.tip(1064,_loc2_.levelConfig.name));
            return false;
         }
      }
      return true;
   }
   
   public function setData(param1:Object) : void
   {
      sellBuyType = param1.dataType;
      this.getMc("sellBugBg").gotoAndStop(sellBuyType + 1);
      var _loc4_:Number = Number(param1.data.id);
      var _loc3_:Number = Number(param1.data.count);
      this.removePropBodyAll(propMessage);
      propMessage.propBodys[0].addPropByItemVo(new ItemVo(_loc4_,_loc3_));
      this.addPropBodyEvent(propMessage);
      var _loc5_:SuperWarehouseVo = voDis[_loc4_];
      var _loc2_:Number = 0;
      if(sellBuyType == 0)
      {
         _loc2_ = Math.floor(WarehouseProxy.currSpacePoint / _loc5_.in_count);
      }
      else if(sellBuyType == 1)
      {
         _loc2_ = Math.floor(WarehouseProxy.currSpacePoint / _loc5_.out_count);
      }
      _loc3_ = Math.min(_loc2_,_loc3_);
      mcNumberBar.totalPage = Math.max(1,_loc3_);
      mcNumberBar.reset();
      this.update();
   }
   
   public function update() : void
   {
      var _loc2_:Number = Number(propMessage.propBodys[0].prop.ID);
      var _loc5_:String = propMessage.propBodys[0].prop.propVo.name;
      var _loc4_:int = int(mcNumberBar.currentPage);
      var _loc8_:SuperWarehouseVo = voDis[_loc2_];
      var _loc3_:Number = 0;
      var _loc7_:int = 0;
      if(sellBuyType == 0)
      {
         _loc3_ = _loc8_.in_count * _loc4_;
         _loc7_ = 1058;
      }
      else if(sellBuyType == 1)
      {
         _loc3_ = _loc8_.out_count * _loc4_;
         _loc7_ = 1059;
      }
      txtTop.text = Unify.tip(_loc7_,[_loc4_,_loc5_,_loc3_]);
      var _loc6_:Number = WarehouseProxy.currSpacePoint;
      var _loc1_:Number = WarehouseProxy.totalSpacePoint;
      txtBottom.text = Unify.tip(1060,[_loc6_,_loc1_]);
   }
   
   protected function createMcNumberBar() : void
   {
      if(mainPanel["numMc"])
      {
         mcNumberBar = CreateComponent.createMcNumberBar(mainPanel["numMc"]);
         mcNumberBar.newAddEventListener("change",(function():*
         {
            var change:Function;
            return change = function(param1:MoonEvent):void
            {
               update();
            };
         })());
      }
   }
   
   override public function dispose() : void
   {
      var _loc1_:int = 0;
      _loc1_ = 0;
      while(_loc1_ < names.length)
      {
         this.removeBtnEventByName(names[_loc1_]);
         _loc1_++;
      }
      super.dispose();
   }
}
