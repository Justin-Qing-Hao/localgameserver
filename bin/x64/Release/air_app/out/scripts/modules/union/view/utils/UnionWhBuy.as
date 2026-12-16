package modules.union.view.utils
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.UnionManager;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.UnionWarehouseVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   import org.moon.sun.McTabBar;
   
   public class UnionWhBuy extends BasicView
   {
      
      protected var mcNumberBar:McNumberBar;
      
      protected var txtTitle:TextField;
      
      protected var txtNum:TextField;
      
      protected var txtNum0:TextField;
      
      protected var itemVo:ItemVo;
      
      protected var vo:UnionWarehouseVo;
      
      protected var names:Array;
      
      protected var type:String;
      
      protected var tabbar:McTabBar;
      
      protected var buyNum0:int = 0;
      
      protected var buyNum1:int = 0;
      
      public function UnionWhBuy(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      protected function initView() : void
      {
         type = "whBuy";
         this.mainPanel = this.addMovieClip(type);
         tabbar = this.getMcTabBar(["b1","b2"]);
         tabbar.tabbarIndex = 0;
      }
      
      override protected function initialization() : void
      {
         var _loc1_:int = 0;
         this.initView();
         this.createTitle();
         this.propMessage = this.createPropBodyMessage(441,235);
         this.createMcNumberBar();
         names = ["btn_close","btn_max","btn_sure"];
         _loc1_ = 0;
         while(_loc1_ < names.length)
         {
            this.addBtnEventByName(names[_loc1_]);
            _loc1_++;
         }
      }
      
      private function createTitle() : void
      {
         txtTitle = this.createTextField(306,196,326,28,"center",20);
         if(type == "whBuy")
         {
            txtNum = this.createTitleText(393,430,165,"",830,"center",16);
            txtNum0 = this.createTitleText(393,400,165,"",830,"center",16);
         }
      }
      
      private function createMcNumberBar() : void
      {
         mcNumberBar = new McNumberBar();
         mcNumberBar.move(367,313);
         mcNumberBar.createMaterialSkin();
         mcNumberBar.newAddEventListener("change",onChange);
         this.addChild(mcNumberBar);
      }
      
      protected function onChange(param1:*) : void
      {
         this.updateTitle();
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(txtTitle)
         {
            this.updateTitle();
            this.initMcNumberBar();
         }
      }
      
      protected function updateTitle() : void
      {
         var _loc6_:int = 0;
         var _loc9_:String = null;
         var _loc8_:int = EveryDaySetting.getIns().leagueBuyItemCnt;
         var _loc1_:Array = UnionManager.getIns().warehouseHelp.dayBuy.split(";");
         var _loc4_:Number = Number(_loc1_[0]);
         var _loc3_:Number = Number(_loc1_[1]);
         var _loc2_:int = mcNumberBar.currentPage;
         var _loc5_:String = itemVo.configVo.name;
         var _loc7_:int = vo.buy_count * _loc2_;
         if(_loc8_ < _loc4_)
         {
            _loc6_ = _loc4_ - _loc8_;
            if(_loc2_ < _loc6_)
            {
               _loc7_ = vo.buy_count * _loc2_ * _loc3_;
            }
            else
            {
               _loc7_ = vo.buy_count * _loc6_ * _loc3_;
               _loc7_ = _loc7_ + vo.buy_count * (_loc2_ - _loc6_);
            }
         }
         if(tabbar.tabbarIndex == 0)
         {
            _loc9_ = ItemVoManager.getIns().getPropName(vo.itemId);
            txtTitle.text = Unify.tip(828,[_loc7_,_loc9_,_loc2_,_loc5_]);
            txtNum.text = Unify.tip(830,_loc8_);
            buyNum0 = vo.buyMaxDayNum2 - _loc8_;
            buyNum0 = buyNum0 > 0 ? buyNum0 : 0;
            txtNum0.text = Unify.tip(942,buyNum0);
         }
         else
         {
            _loc7_ = vo.unionMoney * _loc2_;
            txtTitle.text = Unify.tip(851,[_loc7_,_loc2_,_loc5_]);
            _loc8_ = vo.unionMoneyBuyMaxDayNum - EveryDaySetting.getIns().unionMoneyBuyMaxDayNum;
            txtNum.text = Unify.tip(852,_loc8_);
            txtNum0.text = "";
            buyNum1 = _loc8_;
         }
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         switch(param1.target.name)
         {
            case "btn_close":
               this.removeFromParent();
               break;
            case "btn_max":
               mcNumberBar.setCurrentPageAndUpdatePage(mcNumberBar.totalPage);
               break;
            case "btn_sure":
               _loc3_ = tabbar ? tabbar.tabbarIndex : -1;
               _loc2_ = {
                  "itemId":itemVo.id,
                  "count":mcNumberBar.currentPage,
                  "type":type,
                  "buyType":_loc3_
               };
               this.newDispatchEvent("event-click",_loc2_);
               this.removeFromParent();
         }
      }
      
      public function setData(param1:Object) : void
      {
         this.itemVo = param1 as ItemVo;
         this.removePropBodyAll(propMessage);
         propMessage.propBodys[0].addPropByItemVo(this.itemVo);
         this.addPropBodyEvent(propMessage);
         vo = Unify.vo(this.itemVo.id,"UnionWarehouse");
         this.updateTitle();
         this.initMcNumberBar();
      }
      
      protected function initMcNumberBar() : void
      {
         var _loc1_:int = this.itemVo.count;
         if(tabbar.tabbarIndex == 0)
         {
            _loc1_ = _loc1_ < buyNum0 ? _loc1_ : buyNum0;
         }
         else
         {
            _loc1_ = _loc1_ < buyNum1 ? _loc1_ : buyNum1;
         }
         mcNumberBar.totalPage = _loc1_;
         mcNumberBar.setCurrentPageAndUpdatePage(1);
         this.btnIsMouseEnabled(this.getBtn("btn_max"),_loc1_ > 0);
         this.btnIsMouseEnabled(this.getBtn("btn_sure"),_loc1_ > 0);
      }
      
      override public function dispose() : void
      {
         var _loc1_:int = 0;
         txtTitle = null;
         if(mcNumberBar)
         {
            mcNumberBar.removeFromParent(true);
            _loc1_ = 0;
            while(_loc1_ < names.length)
            {
               this.removeBtnEventByName(names[_loc1_]);
               _loc1_++;
            }
         }
         names = null;
         mcNumberBar = null;
         super.dispose();
      }
   }
}

