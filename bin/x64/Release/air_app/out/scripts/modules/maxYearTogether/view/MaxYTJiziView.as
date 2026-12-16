package modules.maxYearTogether.view
{
   import com.ywxgame.models.manager.MaxYearManager;
   import models.vo.module.ActivityVo;
   import modules.basic.BasicView;
   import modules.shop.model.ShopProxy;
   import modules.utils.CreateComponent;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class MaxYTJiziView extends BasicView
   {
      
      private var items:Array = [];
      
      private var proxy:ShopProxy;
      
      private var iconLoad:IconLoad;
      
      private var vo:ActivityVo;
      
      public function MaxYTJiziView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("jiziPanel");
         super.render();
         vo = Unify.vo(MaxYearManager.getIns().getChildId(4),"Activity");
         this.createItem();
         this.createtTitleTextMultiline(630,110,230,140,"",936,14,3416079);
         CreateComponent.createRedPointBtn("maxYearFont",mainPanel,711,190);
      }
      
      private function createItem() : void
      {
         var _loc4_:int = 0;
         var _loc3_:Item = null;
         var _loc2_:Array = vo.childIds;
         var _loc1_:Array = Unify.vosByArray(_loc2_,"Shop");
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc3_ = new Item(this.moduleName);
            _loc3_.setData(_loc1_[_loc4_]);
            _loc3_.newAddEventListener("event-click",onClick);
            this.addChild(_loc3_);
            items.push(_loc3_);
            _loc4_++;
         }
         Unify.displayRank(items,1,3,3,250,220);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.update();
            _loc2_++;
         }
      }
   }
}

import com.ywxgame.models.manager.BagModelManager;
import com.ywxgame.models.manager.ShopMallManager;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ShopVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.Prop;
import org.moon.TextManager;
import org.moon.sun.McButton;
import org.moon.sun.McNumberBar;

class Item extends BasicView
{
   
   private var items:Array = [];
   
   private var txtRemain:TextField;
   
   private var vo:ShopVo;
   
   private var numMc:MovieClip;
   
   protected var mcNumberBar:McNumberBar;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClipAt("jiziItem");
      this.propMessage = this.createPropBodyMessage(434,2);
      this.createItem();
      txtRemain = this.createTextField(516,9,54,21,"center",14,0);
      this.getBtn("btn").addEventListener("click",onClick);
      numMc = this.getMc("numMc");
      numMc.visible = false;
      this.createMcNumberBar();
   }
   
   protected function createMcNumberBar() : void
   {
      var txt:TextField;
      var numMc:MovieClip;
      var createMcButton:*;
      if(mainPanel["numMc"])
      {
         createMcButton = function(param1:String, param2:MovieClip):McButton
         {
            var _loc3_:McButton = new McButton();
            _loc3_.buttonmc = param2[param1];
            return _loc3_;
         };
         mcNumberBar = new McNumberBar();
         txt = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
         numMc = mainPanel["numMc"];
         numMc.addChild(txt);
         txt.text = "1";
         mcNumberBar.addMcItem(createMcButton("btn_remove",numMc),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",numMc),"add");
         mcNumberBar.addTextItem(txt);
      }
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      var _loc2_:Object = {
         "shopId":vo.id,
         "count":int(vo.sell_count) * mcNumberBar.currentPage
      };
      this.newDispatchEvent("event-click",_loc2_);
   }
   
   private function createItem() : void
   {
      var _loc4_:int = 0;
      var _loc2_:MovieClip = null;
      var _loc3_:TextField = null;
      var _loc1_:int = 5;
      _loc4_ = 0;
      while(_loc4_ < _loc1_)
      {
         _loc2_ = addMovieClipAt("jiziItemChild");
         _loc3_ = this.createTextField(6,49,65,20,"center",14,0);
         _loc2_.addChild(_loc3_);
         _loc2_.txtNum = _loc3_;
         items.push(_loc2_);
         _loc4_++;
      }
      Unify.hide(items);
      Unify.displayRank(items,items.length,-3);
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as ShopVo;
      this.update();
   }
   
   public function update() : void
   {
      var _loc10_:int = 0;
      var _loc6_:MovieClip = null;
      var _loc1_:int = 0;
      var _loc7_:Prop = null;
      var _loc8_:int = 0;
      var _loc9_:int = 0;
      var _loc3_:int = 0;
      var _loc5_:Array = vo.consume_subType.split(",");
      var _loc4_:Array = vo.consume_count.split(",");
      var _loc2_:int = int(_loc5_.length);
      _loc10_ = 0;
      while(_loc10_ < _loc2_)
      {
         _loc6_ = items[_loc10_];
         _loc1_ = int(_loc5_[_loc10_]);
         _loc7_ = new Prop(_loc1_);
         _loc6_.visible = true;
         _loc6_.container.removeChildren();
         _loc6_.container.addChild(_loc7_);
         _loc8_ = int(_loc4_[_loc10_]);
         _loc9_ = BagModelManager.getIns().getUseItemNumById(_loc1_);
         _loc6_.txtNum.text = _loc9_ + "/" + _loc8_;
         _loc10_++;
      }
      propMessage.propBodys[0].addPropByItemVo(new ItemVo(Number(vo.sell_subType),Number(vo.sell_count)));
      this.addPropBodyEvent(propMessage);
      if(vo.purchaseMaxNum > 0)
      {
         _loc3_ = ShopMallManager.getIns().getShopLimitNumById(vo.id);
         _loc3_ = vo.purchaseMaxNum - _loc3_;
         txtRemain.text = "剩余：" + _loc3_;
      }
      else
      {
         txtRemain.text = "";
      }
      if(_loc5_.length == 1)
      {
         if(_loc9_ >= 10)
         {
            numMc.visible = true;
            mcNumberBar.totalPage = _loc9_;
         }
         else
         {
            numMc.visible = false;
         }
      }
   }
}
