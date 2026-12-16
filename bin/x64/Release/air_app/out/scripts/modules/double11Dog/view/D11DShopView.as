package modules.double11Dog.view
{
   import flash.text.TextField;
   import models.vo.module.Double11ShopVo;
   import modules.basic.BasicViewNumPageArrowNoText;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class D11DShopView extends BasicViewNumPageArrowNoText
   {
      
      private var txtTicket:TextField;
      
      public function D11DShopView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("shopPanel");
         super.render();
         this.initData();
         this.createText();
         this.createItem();
         this.createMcNumberBar();
         this.setData({});
      }
      
      private function createText() : void
      {
         this.createTitleText(545,70,255,"",518,"right",18,16764006);
         this.txtTicket = this.createTextField(494,547,130,23,"left");
         this.updateMoney();
      }
      
      public function updateMoney() : void
      {
         if(this.txtTicket)
         {
            this.txtTicket.text = "点券：" + Unify.ticket;
         }
      }
      
      private function initData() : void
      {
         var _loc4_:int = 0;
         var _loc3_:Double11ShopVo = null;
         var _loc2_:Array = Unify.vos("Double11Shop");
         var _loc1_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.isOpen === 1)
            {
               _loc1_.push(_loc3_);
            }
            _loc4_++;
         }
         Unify.arraySortByParam(_loc1_,"order");
         this.setVosData(_loc1_);
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 4;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            this.addChild(_loc1_);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,onePageNum,5,0,91,132);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = items[_loc3_];
            _loc2_.setData(vos[_loc3_]);
            _loc3_++;
         }
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = items[_loc2_];
            _loc1_.update();
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.newRemoveEventListener("event-click",onClick);
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.Double11ShopVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.prop.PropBody;
import org.moon.TipsManager;

class Item extends BasicView implements IData
{
   
   private var txtName:TextField;
   
   private var txtPools:TextField;
   
   private var txtMoney:TextField;
   
   private var vo:Double11ShopVo;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      var _loc2_:int = 0;
      var _loc1_:PropBody = null;
      this.mainPanel = this.addMovieClip("shopItem");
      propMessage = this.createPropBodyMessage(0,0,3);
      _loc2_ = 0;
      while(_loc2_ < 3)
      {
         _loc1_ = propMessage.propBodys[_loc2_];
         if(_loc2_ == 0)
         {
            _loc1_.x = 62;
            _loc1_.y = 63;
         }
         else
         {
            _loc1_.y = 177;
            _loc1_.x = _loc2_ == 1 ? 29 : 97;
         }
         _loc2_++;
      }
      txtName = this.createTextField(40,16,105,25,"center",18,16777113);
      txtPools = this.createTextField(25,242,136,25,"center",18);
      txtMoney = this.createTextField(25,284,136,25,"center",18,0);
      mainPanel.addChild(propMessage);
      mainPanel.addChild(txtName);
      mainPanel.addChild(txtPools);
      this.getBtn("btn").addEventListener("click",onClick);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var event:MouseEvent = param1;
      var money:int = int(vo.consume_count);
      var count:int = int(vo.sell_count.split(",")[0]);
      var name:String = propMessage.propBodys[0].prop.Name;
      var tip:String = TipsManager.buy(money,"点券",count,name);
      againSure(0,tip,true).backFunction = (function():*
      {
         var callFun:Function;
         return callFun = function():void
         {
            newDispatchEvent("event-click",{"shopId":vo.id});
         };
      })();
   }
   
   public function setData(param1:Object) : void
   {
      var _loc5_:int = 0;
      var _loc3_:ItemVo = null;
      this.vo = param1 as Double11ShopVo;
      this.removePropBodyAll(propMessage);
      var _loc2_:Array = vo.sell_subType.split(",");
      var _loc4_:Array = vo.sell_count.split(",");
      _loc5_ = 0;
      while(_loc5_ < _loc2_.length)
      {
         _loc3_ = new ItemVo(_loc2_[_loc5_],_loc4_[_loc5_]);
         propMessage.propBodys[_loc5_].addPropByItemVo(_loc3_);
         _loc5_++;
      }
      this.addPropBodyEvent(propMessage);
      txtName.text = propMessage.propBodys[0].prop.Name;
      txtPools.text = "奖金池+" + vo.pool_yuanbao + "元宝";
      txtMoney.text = "价格：" + vo.consume_count + "点券";
      this.update();
   }
   
   public function update() : void
   {
   }
   
   override public function dispose() : void
   {
      this.getBtn("btn").removeEventListener("click",onClick);
      super.dispose();
   }
}
