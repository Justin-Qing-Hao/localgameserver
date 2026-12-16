package modules.freeMaze.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.FreeMazeCommon;
   import modules.basic.BasicHelp;
   import modules.basic.BasicViewNumPage;
   import modules.freeMaze.model.FMProxy;
   import modules.freeMaze.model.SkinDataManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class FMShopView extends BasicViewNumPage
   {
      
      private var shopData:Object = {};
      
      private var labels:Array = [];
      
      private var tabbar:McTabBar;
      
      private var items:Array = [];
      
      private var vos:Array;
      
      private var txtYuanbao:TextField;
      
      private var txtTicket:TextField;
      
      private var txtFMMoney:TextField;
      
      public function FMShopView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = FreeMazeCommon.skinLabel.split(";");
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            labels.push({
               "name":_loc1_[_loc2_],
               "type":int(_loc2_ + 1)
            });
            _loc2_++;
         }
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("shopPanel");
         super.render();
         this.txtTicket = this.createTextField(496,523,131,23);
         this.txtYuanbao = this.createTextField(682,523,131,23);
         this.txtFMMoney = this.createTextField(682,119,131,23);
         this.initData();
         this.createItems();
         this.createTabbar();
         this.updateMoney();
         help = new BasicHelp(this.mainPanel);
         help.tip.addDisplayEvent("btn_buy",585);
      }
      
      private function initData() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Array = SkinDataManager.getIns().data;
         _loc3_ = 0;
         while(_loc3_ < labels.length)
         {
            for each(var _loc2_:Object in _loc1_)
            {
               if(_loc2_.type == int(_loc3_ + 1) && _loc2_.isOpen == 1)
               {
                  if(!shopData.hasOwnProperty(_loc2_.type))
                  {
                     shopData[_loc2_.type] = [];
                  }
                  shopData[_loc2_.type].push(_loc2_);
               }
            }
            _loc3_++;
         }
      }
      
      private function createTabbar() : void
      {
         var _loc5_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc4_:TextField = null;
         var _loc1_:Array = [];
         var _loc3_:int = int(labels.length);
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc2_ = this.getMovieClip("rankLabel");
            _loc4_ = this.createTextField(8,7,62,25,"center",18);
            _loc4_.text = labels[_loc5_].name;
            _loc2_.addChild(_loc4_);
            this.addChild(_loc2_);
            _loc1_.push(_loc2_);
            _loc5_++;
         }
         Unify.displayRank(_loc1_,_loc3_,1,1,90,116);
         this.tabbar = this.getArrayMcTabBar(_loc1_);
         this.tabbar.tabbarIndex = 0;
      }
      
      private function createItems() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         this.onePageNum = 9;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            this.items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,3,6,6,92,155);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function update() : void
      {
         this.updateViewer(recordPage);
         this.updateMoney();
      }
      
      public function get type() : int
      {
         return tabbar.tabbarIndex + 1;
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc4_);
            if(_loc3_ < total)
            {
               _loc2_ = items[_loc4_];
               _loc2_.setData(vos[_loc3_]);
               _loc2_.visible = true;
            }
            _loc4_++;
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:int = tabbar.tabbarIndex + 1;
         vos = shopData[_loc2_];
         Unify.arraySortByParam(vos,"order");
         total = vos.length;
         this.createNumPageBar(total,300,519);
         this.getBtn("btn_buy").visible = _loc2_ != 4;
      }
      
      public function updateMoney() : void
      {
         if(this.txtTicket)
         {
            this.txtTicket.text = "点券：" + Unify.ticket;
            this.txtYuanbao.text = "元宝：" + Unify.yuanbao;
            this.txtFMMoney.text = "迷宫币：" + FMProxy.myInfoVo.freeMazeMoney;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(tabbar)
         {
            tabbar.removeFromParent(true);
            tabbar = null;
            _loc2_ = 0;
            while(_loc2_ < onePageNum)
            {
               _loc1_ = items[_loc2_];
               _loc1_.newRemoveEventListener("event-click",onClick);
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
            shopData = null;
            vos = null;
         }
      }
   }
}

import flash.display.MovieClip;
import flash.display.Sprite;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.FreeMazeShopVo;
import modules.basic.BasicView;
import modules.freeMaze.model.FMProxy;
import modules.utils.IconLoad;
import modules.utils.prop.ItemType;
import org.moon.TipsManager;
import org.moon.basic.BasicUI;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView
{
   
   protected var container:MovieClip;
   
   protected var txtName:TextField;
   
   protected var txtMoney:TextField;
   
   protected var txtOwn:TextField;
   
   protected var btnBuy:McButton;
   
   protected var vo:FreeMazeShopVo;
   
   protected var iconLoad:IconLoad;
   
   public function Item(param1:*)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("shopItem");
      container = this.getMc("container");
      container.stop();
      txtName = this.createTextField(120,14,133,25,"left",18,0);
      txtMoney = this.createTextField(120,44,133,23,"left",16);
      txtOwn = this.createTextField(120,71,133,25,"left",18,0);
      txtOwn.text = "已拥有";
      btnBuy = this.createMcButton("btnBuy");
      iconLoad = new IconLoad();
      iconLoad.newAddEventListener("complete",onComplete);
      iconLoad.addEventListener("mouseMove",onTips);
      var _loc1_:Sprite = BasicUI.getRect(88,88,0,6,6);
      container.addChild(iconLoad);
      container.addChild(_loc1_);
      iconLoad.mask = _loc1_;
   }
   
   protected function onTips(param1:MouseEvent) : void
   {
      if(vo.tips != "-1")
      {
         TipsManager.getIns().showSimple(vo.tips,iconLoad);
      }
   }
   
   protected function onComplete(param1:MoonEvent) : void
   {
      iconLoad.x = 100 - iconLoad.width >> 1;
      iconLoad.y = 100 - iconLoad.height >> 1;
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as FreeMazeShopVo;
      txtName.text = vo.name;
      txtMoney.text = ItemType.getMoneyName(vo.consume_subType) + "：" + vo.consume_count;
      iconLoad.load(iconLoad.getIconUrlByType("freeMaze/shop",vo.icon));
      var _loc2_:Boolean = Boolean(FMProxy.myInfoVo.skin[vo.id]);
      btnBuy.buttonmc.visible = !_loc2_;
      txtOwn.visible = _loc2_;
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",vo);
   }
   
   override public function dispose() : void
   {
      if(iconLoad)
      {
         iconLoad.removeEventListener("mouseMove",onTips);
         iconLoad.removeFromParent(true);
         iconLoad = null;
         vo = null;
      }
   }
}
