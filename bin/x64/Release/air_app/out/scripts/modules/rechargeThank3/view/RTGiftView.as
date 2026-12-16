package modules.rechargeThank3.view
{
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class RTGiftView extends BasicView
   {
      
      private var items:Array = [];
      
      public function RTGiftView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc4_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClipAt("giftPanel");
         super.render();
         _loc4_ = 0;
         while(_loc4_ < 2)
         {
            _loc1_ = new Item(this.getMc("item_" + _loc4_));
            _loc1_.setIndex(_loc4_ + 1);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc4_++;
         }
         var _loc3_:Array = Unify.vos("ConsumerGift");
         var _loc2_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_].showType == 1)
            {
               _loc2_.push(_loc3_[_loc4_]);
            }
            _loc4_++;
         }
         Unify.arraySortByParam(_loc2_,"id");
         _loc4_ = 0;
         while(_loc4_ < 2)
         {
            items[_loc4_].setData(_loc2_[_loc4_]);
            _loc4_++;
         }
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1101);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            items[_loc1_].update();
            _loc1_++;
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
               _loc1_.newAddEventListener("event-click",onClick);
               _loc1_.dispose();
               _loc2_++;
            }
            items = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.RechargeManager;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ConsumerGiftVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import org.moon.TipsManager;
import org.moon.sun.McProgressBar;

class Item extends BasicView
{
   
   protected var pregress:McProgressBar;
   
   protected var vo:ConsumerGiftVo;
   
   protected var txtAll:TextField;
   
   protected var txtRemain:TextField;
   
   protected var txtGet:TextField;
   
   protected var txtExp:TextField;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      pregress = this.getMcProgress(this.getMc("pregress"));
      propMessage = this.createPropBodyMessage(169,149);
      this.addItem(propMessage);
      txtAll = this.createTextField(59,84,26,25,"center",20,16766976);
      txtRemain = this.createTextField(53,263,135,25,"center",18);
      txtGet = this.createTextField(219,263,135,25,"center",18);
      txtExp = this.createTextField(168,88,135,25,"center",18,16777215,true);
      this.addItem(txtAll);
      this.addItem(txtRemain);
      this.addItem(txtGet);
      this.addItem(txtExp);
      this.addBtnEventByName("btn");
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"id":vo.id});
   }
   
   public function setIndex(param1:int) : void
   {
      this.mainPanel.bg.gotoAndStop(param1);
   }
   
   public function setData(param1:ConsumerGiftVo) : void
   {
      vo = param1;
      this.removePropBodyAll(propMessage);
      propMessage.propBodys[0].addPropByItemVo(new ItemVo(101000026,vo.count));
      this.addPropBodyEvent(propMessage);
      this.update();
   }
   
   public function update() : void
   {
      var _loc4_:int = RechargeManager.getIns().getConsumeTicket(vo.activityId);
      var _loc2_:int = int(vo.consumeTicket);
      var _loc1_:int = _loc4_ % _loc2_;
      txtExp.text = _loc1_ + "/" + _loc2_;
      pregress.value = _loc1_ / _loc2_;
      var _loc6_:int = Math.floor(_loc4_ / _loc2_);
      var _loc5_:int = RechargeManager.getIns().getConsumeGiftInfo(vo.id);
      var _loc3_:int = _loc6_ - _loc5_;
      txtAll.text = String(_loc6_);
      txtRemain.htmlText = TipsManager.common("可领取次数：") + TipsManager.selectColor(String(_loc3_),"#FF6600");
      txtGet.htmlText = TipsManager.common("已领取次数：") + TipsManager.selectColor(String(_loc5_),"#FF6600");
      this.buttonIsGray(this.getBtn("btn"),_loc3_ == 0);
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn");
      super.dispose();
   }
}
