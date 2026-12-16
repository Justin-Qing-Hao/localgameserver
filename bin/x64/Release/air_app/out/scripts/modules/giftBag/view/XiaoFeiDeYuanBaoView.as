package modules.giftBag.view
{
   import com.ywxgame.models.manager.RechargeManager;
   import flash.text.TextField;
   import models.vo.module.ConsumerGiftVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   
   public class XiaoFeiDeYuanBaoView extends BasicView
   {
      
      public var vo:ConsumerGiftVo;
      
      protected var txtMoney:TextField;
      
      protected var log:LogView;
      
      public function XiaoFeiDeYuanBaoView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("xiaoFeiDeYuanBao");
         super.render();
         this.log = new LogView(this.moduleName);
         this.propMessage = this.createPropBodyMessage(602,287);
         this.txtMoney = this.createTextField(432,478,397,25,"center",18,16772020,true,9646362);
         this.setData();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1117);
      }
      
      private function setData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = Unify.vos("ConsumerGift");
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            if(_loc1_[_loc2_].showType == 2)
            {
               vo = _loc1_[_loc2_];
            }
            _loc2_++;
         }
         log.vo = vo;
         this.createTitleText(270,526,450,Unify.getEndTime(null,vo.activityId),0,"center",18,16772020,true,9646362);
         this.removePropBodyAll(propMessage);
         propMessage.propBodys[0].addPropByItemVo(new ItemVo(101000007,vo.count));
         this.addPropBodyEvent(propMessage);
         this.update();
      }
      
      public function update() : void
      {
         var _loc5_:int = RechargeManager.getIns().getConsumeTicket(vo.activityId);
         var _loc2_:int = vo.consumeTicket;
         var _loc1_:int = _loc5_ % _loc2_;
         var _loc7_:int = Math.floor(_loc5_ / _loc2_);
         var _loc6_:int = RechargeManager.getIns().getConsumeGiftInfo(vo.id);
         var _loc4_:int = _loc7_ - _loc6_;
         var _loc3_:int = _loc4_ * vo.count;
         propMessage.propBodys[0].addFenShu(String(_loc3_));
         txtMoney.text = "累计消耗点券：" + _loc5_ + "   已领取元宝：" + _loc6_ * vo.count;
         this.buttonIsGray(this.getBtn("btnGet"),_loc4_ == 0);
      }
      
      public function openLog() : void
      {
         this.addChild(log);
         log.update();
      }
   }
}

import com.ywxgame.models.manager.RechargeManager;
import com.ywxgame.models.manager.RedPacketManager;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ConsumerGiftVo;
import modules.basic.BasicViewNumPage;
import modules.utils.Unify;
import org.moon.event.MoonEvent;
import org.moon.sun.McNextPrevNumBar;

class LogView extends BasicViewNumPage
{
   
   private var title1:TextField;
   
   private var title2:TextField;
   
   private var items:Array = [];
   
   private var logs:Array;
   
   protected var numberBar:McNextPrevNumBar;
   
   public var vo:ConsumerGiftVo;
   
   public function LogView(param1:String)
   {
      super();
      this.moduleName = param1;
   }
   
   override protected function render() : void
   {
      var _loc2_:int = 0;
      var _loc1_:TextField = null;
      mainPanel = addMovieClipAt("logView");
      super.render();
      title1 = this.createTextField(370,131,207,25,"center",18,13578496);
      title2 = this.createTextField(370,160,207,25,"center",18,13578496);
      onePageNum = 10;
      _loc2_ = 0;
      while(_loc2_ < onePageNum)
      {
         _loc1_ = this.createTextField(333,214 + _loc2_ * 28,281,23,"left");
         _loc1_.text = "测试" + _loc2_;
         items.push(_loc1_);
         _loc2_++;
      }
      this.addBtnEventByName("btn_close");
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.removeFromParent();
   }
   
   public function update() : void
   {
      var _loc2_:int = RechargeManager.getIns().getConsumeTicket(vo.activityId);
      var _loc1_:int = RechargeManager.getIns().getConsumeGiftInfo(vo.id);
      title1.text = Unify.tip(919,_loc2_);
      title2.text = "已经获得元宝：" + _loc1_ * vo.count + "元宝";
      logs = RedPacketManager.getIns().getLogByTime(vo.activityId);
      total = logs.length;
      if(total > 0)
      {
         this.createNumPageBarNew(total,490,490);
      }
      else
      {
         Unify.hide(items);
      }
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
      numberBar.setPageNum(8);
      numberBar.setData(Math.ceil(param1 / onePageNum));
      numberBar.createPageBar(param2,param3);
      this.addChild(numberBar);
   }
   
   protected function onNumberBarChange(param1:MoonEvent) : void
   {
      recordPage = int(param1.data) - 1;
      this.updateViewer(recordPage);
   }
   
   override protected function updateViewer(param1:int) : void
   {
      var _loc4_:int = 0;
      var _loc2_:int = 0;
      var _loc3_:TextField = null;
      Unify.hide(items);
      _loc4_ = 0;
      while(_loc4_ < onePageNum)
      {
         _loc2_ = int(getArrayIndex(_loc4_));
         if(_loc2_ < total)
         {
            _loc3_ = items[_loc4_];
            _loc3_.visible = true;
            _loc3_.text = logs[_loc2_];
         }
         _loc4_++;
      }
   }
   
   override public function dispose() : void
   {
      super.dispose();
   }
}
