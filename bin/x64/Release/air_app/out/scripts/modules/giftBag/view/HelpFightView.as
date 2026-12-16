package modules.giftBag.view
{
   import com.ywxgame.models.manager.ActivityManager;
   import com.ywxgame.models.manager.ShopMallManager;
   import models.vo.module.ActivityVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class HelpFightView extends BasicView
   {
      
      private var ids:Array;
      
      private var items:Array = [];
      
      private var avo:ActivityVo;
      
      public function HelpFightView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClipAt("helpFight");
         super.render();
         this.createTitleText(255,453,177,"",880);
         avo = Unify.vo(347,"Activity");
         ids = avo.childIds;
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            _loc1_ = new Item();
            _loc1_.setPanelByMc(this.getMc("item" + (int(_loc2_ + 1))));
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc1_.setData(ids[_loc2_],_loc2_);
            _loc2_++;
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         _loc2_["activeId"] = avo.id;
         this.newDispatchEvent("event-click",_loc2_);
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Item = null;
         var _loc6_:int = 0;
         var _loc1_:Item = null;
         var _loc4_:Object = ActivityManager.getIns().getDataOtherById(347);
         if(_loc4_)
         {
            _loc5_ = 2;
            _loc7_ = 0;
            while(_loc7_ < _loc5_)
            {
               _loc2_ = int(ids[_loc7_]);
               _loc3_ = items[_loc7_];
               if(_loc3_.myIndex == _loc4_.i)
               {
                  _loc3_.update(1);
                  _loc6_ = 0;
                  while(_loc6_ < _loc5_)
                  {
                     _loc1_ = items[_loc6_];
                     if(_loc1_ != _loc3_)
                     {
                        if(ShopMallManager.getIns().getShopLimitNumById(_loc1_.shopId) > 0)
                        {
                           _loc1_.update(1);
                        }
                        else
                        {
                           _loc1_.update(2);
                        }
                     }
                     _loc6_++;
                  }
               }
               _loc7_++;
            }
         }
      }
   }
}

import flash.events.MouseEvent;
import flash.text.TextField;
import models.proxys.RequestProxy;
import models.vo.module.ShopVo;
import models.vo.players.ItemVo;
import modules.basic.BasicItem;
import modules.utils.Unify;
import modules.utils.prop.PropBody;

class Item extends BasicItem
{
   
   protected var vo:ShopVo;
   
   protected var txtMoney:TextField;
   
   protected var index:int;
   
   public function Item()
   {
      super("");
   }
   
   override protected function panelInitComplete() : void
   {
      this.propMessage = this.createPropBodyMessage(25,42,2,2,10);
      this.addItem(propMessage);
      this.addBtnEventByName("btn");
      txtMoney = this.createTextField(13,148,154,21,"center",14);
      this.addItem(txtMoney);
   }
   
   public function setData(param1:int, param2:*) : void
   {
      var _loc6_:int = 0;
      var _loc4_:PropBody = null;
      this.index = param2;
      vo = Unify.vo(param1,"Shop");
      var _loc3_:Array = vo.sell_subType.split(",");
      var _loc5_:Array = vo.sell_count.split(",");
      _loc6_ = 0;
      while(_loc6_ < _loc3_.length)
      {
         _loc4_ = this.propMessage.propBodys[_loc6_];
         _loc4_.addPropByItemVo(new ItemVo(_loc3_[_loc6_],_loc5_[_loc6_]));
         _loc6_++;
      }
      this.addPropBodyEvent(propMessage);
      this.hide("icon");
      this.txtMoney.text = "";
   }
   
   public function update(param1:int) : void
   {
      if(param1 == 1)
      {
         this.hide("btn");
         this.show("icon");
      }
      else if(param1 == 2)
      {
         this.txtMoney.text = Unify.tip(881,vo.consume_count);
      }
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      if(this.txtMoney.text == "")
      {
         this.newDispatchEvent("event-click",{"i":index});
      }
      else
      {
         againSure(0,"确定花费" + vo.consume_count + "点券领取？").backFunction = buyShop;
      }
   }
   
   protected function buyShop() : void
   {
      var _loc1_:RequestProxy = new RequestProxy();
      _loc1_.buyShop({
         "shopId":shopId,
         "count":1
      });
   }
   
   public function get myIndex() : int
   {
      return index;
   }
   
   public function get shopId() : int
   {
      return vo.id;
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn");
      super.dispose();
   }
}
